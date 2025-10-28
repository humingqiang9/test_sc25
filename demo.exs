#!/usr/bin/env elixir

# 导入宏模块
Code.compile_file("compiler_info_macro.ex")

# 使用宏
defmodule DemoModule do
  import CompilerInfoMacro

  def demo_function do
    print_compilation_info("Demo compilation message")
    IO.puts("Function executed successfully!")
  end

  def another_demo do
    print_compilation_info("Another demo message")
    IO.puts("Another function executed successfully!")
  end
end

# 调用函数
DemoModule.demo_function()
DemoModule.another_demo()

# 查找并显示生成的文件
generated_files = Path.wildcard("compilation_info_*.ex")
IO.puts("\nGenerated files:")
Enum.each(generated_files, fn file ->
  IO.puts("- #{file}")
end)