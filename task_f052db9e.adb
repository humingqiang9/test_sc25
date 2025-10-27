with Ada.Text_IO; use Ada.Text_IO;
with Ada.Task_Identification;

procedure Parallel_Tasks is
   task type Printer_Task;
   type Task_Access is access Printer_Task;
   
   task body Printer_Task is
      Task_Id : Ada.Task_Identification.Task_Id;
   begin
      Task_Id := Ada.Task_Identification.Current_Task;
      for I in 1..5 loop
         Put_Line("Task " & Ada.Task_Identification.Image(Task_Id) & " printing message " & Integer'Image(I));
         delay 0.1; -- 短暂延迟以便观察并行效果
      end loop;
   end Printer_Task;
   
   -- 创建多个任务实例
   Task1 : aliased Printer_Task;
   Task2 : aliased Printer_Task;
   Task3 : aliased Printer_Task;

begin
   Put_Line("Starting parallel tasks...");
   
   -- 主任务等待所有子任务完成
   null; -- 任务会在程序结束时自动等待完成
   
   Put_Line("All tasks completed.");
end Parallel_Tasks;