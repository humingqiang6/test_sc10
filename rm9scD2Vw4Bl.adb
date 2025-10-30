with Ada.Text_IO; use Ada.Text_IO;

procedure Parallel_Messages_Task is

   task Task_1 is
      entry Start;
   end Task_1;

   task Task_2 is
      entry Start;
   end Task_2;

   task Task_3 is
      entry Start;
   end Task_3;

   task body Task_1 is
   begin
      accept Start;
      for I in 1..5 loop
         Put_Line("Task 1 - Message " & Integer'Image(I));
         delay 0.1;  -- 稍微延迟以展示并行性
      end loop;
   end Task_1;

   task body Task_2 is
   begin
      accept Start;
      for I in 1..5 loop
         Put_Line("Task 2 - Message " & Integer'Image(I));
         delay 0.1;  -- 稍微延迟以展示并行性
      end loop;
   end Task_2;

   task body Task_3 is
   begin
      accept Start;
      for I in 1..5 loop
         Put_Line("Task 3 - Message " & Integer'Image(I));
         delay 0.1;  -- 稍微延迟以展示并行性
      end loop;
   end Task_3;

begin
   -- 启动所有任务
   Task_1.Start;
   Task_2.Start;
   Task_3.Start;

   Put_Line("Main procedure continues...");
   
   -- 等待一段时间以确保所有任务完成
   delay 1.0;
   
   Put_Line("All tasks completed.");
end Parallel_Messages_Task;