#!/usr/bin/env elixir

# 由于环境中没有安装Elixir，这个脚本只是用来展示如何测试宏的语法
# 如果有Elixir环境，可以通过运行此脚本来验证宏的定义

IO.puts("Elixir宏定义语法检查")
IO.puts("=====================")
IO.puts("宏定义文件: compile_info_macro.ex")
IO.puts("该文件定义了一个名为CompileInfoMacro的模块，其中包含一个宏print_compile_info")
IO.puts("该宏可以在编译时收集信息并将其保存到随机命名的.ex文件中")
IO.puts("")
IO.puts("要运行此宏的测试，请在安装了Elixir的环境中执行:")
IO.puts("  elixir compile_info_macro.ex")
IO.puts("")
IO.puts("或者在iex中测试:")
IO.puts("  iex compile_info_macro.ex")
IO.puts("  iex> TestModule.test_function()")