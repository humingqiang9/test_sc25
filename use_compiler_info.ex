# 引入宏定义
Code.require_file("compiler_info_macro_def.ex")
require CompilerInfoMacro

defmodule ExampleModule do
  require CompilerInfoMacro

  def hello do
    "Hello from #{__MODULE__}!"
  end
end

# 使用宏打印编译时信息
CompilerInfoMacro.print_compile_time_info(ExampleModule)

# 测试模块功能
IO.puts("测试模块功能:")
IO.puts(ExampleModule.hello())