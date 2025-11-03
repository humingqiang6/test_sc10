with Ada.Text_IO; use Ada.Text_IO;
with Ada.Task_Identification;

procedure Parallel_Messages is
   task type Message_Task;
   task body Message_Task is
      Task_Id : Ada.Task_Identification.Task_Id;
   begin
      Task_Id := Ada.Task_Identification.Current_Task;
      for I in 1..5 loop
         Put_Line("Task " & Ada.Task_Identification.Image(Task_Id) & " - Message " & Integer'Image(I));
         delay 0.1;
      end loop;
   end Message_Task;

   Task1 : Message_Task;
   Task2 : Message_Task;
   Task3 : Message_Task;
begin
   null; -- 主任务等待所有子任务完成
end Parallel_Messages;