-- Pacote genérico para listas em Ada
-- Implementa uma lista encadeada simples de elementos genéricos

generic
   type Element_Type is private;
package Generic_List is

   -- Tipo para representar um nó da lista
   type List_Node;
   type List_Access is access List_Node;

   type List_Node is record
      Data : Element_Type;
      Next : List_Access := null;
   end record;

   -- Tipo para representar a lista
   type List is record
      Head : List_Access := null;
      Tail : List_Access := null;
      Size : Natural := 0;
   end record;

   -- Inicializa uma lista vazia
   procedure Initialize (L : in out List);

   -- Verifica se a lista está vazia
   function Is_Empty (L : in List) return Boolean;

   -- Retorna o tamanho da lista
   function Length (L : in List) return Natural;

   -- Adiciona um elemento no final da lista
   procedure Append (L : in out List; Item : in Element_Type);

   -- Adiciona um elemento no início da lista
   procedure Prepend (L : in out List; Item : in Element_Type);

   -- Remove e retorna o primeiro elemento da lista
   -- Lança exceção se a lista estiver vazia
   function Remove_First (L : in out List) return Element_Type;

   -- Remove e retorna o último elemento da lista
   -- Lança exceção se a lista estiver vazia
   function Remove_Last (L : in out List) return Element_Type;

   -- Limpa toda a lista, liberando memória
   procedure Clear (L : in out List);

   -- Exceção para lista vazia
   Empty_List_Error : exception;

end Generic_List;

package body Generic_List is

   procedure Initialize (L : in out List) is
   begin
      L.Head := null;
      L.Tail := null;
      L.Size := 0;
   end Initialize;

   function Is_Empty (L : in List) return Boolean is
   begin
      return L.Size = 0;
   end Is_Empty;

   function Length (L : in List) return Natural is
   begin
      return L.Size;
   end Length;

   procedure Append (L : in out List; Item : in Element_Type) is
      New_Node : List_Access := new List_Node'(Item, null);
   begin
      if L.Tail = null then
         L.Head := New_Node;
         L.Tail := New_Node;
      else
         L.Tail.Next := New_Node;
         L.Tail := New_Node;
      end if;
      L.Size := L.Size + 1;
   end Append;

   procedure Prepend (L : in out List; Item : in Element_Type) is
      New_Node : List_Access := new List_Node'(Item, null);
   begin
      if L.Head = null then
         L.Head := New_Node;
         L.Tail := New_Node;
      else
         New_Node.Next := L.Head;
         L.Head := New_Node;
      end if;
      L.Size := L.Size + 1;
   end Prepend;

   function Remove_First (L : in out List) return Element_Type is
      Old_Head : List_Access;
      Result   : Element_Type;
   begin
      if L.Head = null then
         raise Empty_List_Error;
      end if;

      Old_Head := L.Head;
      Result := Old_Head.Data;
      L.Head := Old_Head.Next;

      if L.Head = null then
         L.Tail := null;
      end if;

      L.Size := L.Size - 1;
      free (Old_Head);

      return Result;
   end Remove_First;

   function Remove_Last (L : in out List) return Element_Type is
      Current  : List_Access;
      Previous : List_Access;
      Result   : Element_Type;
   begin
      if L.Head = null then
         raise Empty_List_Error;
      end if;

      if L.Head = L.Tail then
         Result := L.Head.Data;
         free (L.Head);
         L.Head := null;
         L.Tail := null;
         L.Size := L.Size - 1;
         return Result;
      end if;

      Current := L.Head;
      Previous := null;

      while Current /= L.Tail loop
         Previous := Current;
         Current := Current.Next;
      end loop;

      Result := Current.Data;
      Previous.Next := null;
      L.Tail := Previous;
      L.Size := L.Size - 1;
      free (Current);

      return Result;
   end Remove_Last;

   procedure Clear (L : in out List) is
      Current : List_Access;
      Next    : List_Access;
   begin
      Current := L.Head;
      while Current /= null loop
         Next := Current.Next;
         free (Current);
         Current := Next;
      end loop;
      L.Head := null;
      L.Tail := null;
      L.Size := 0;
   end Clear;

end Generic_List;
