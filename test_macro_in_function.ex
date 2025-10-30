# 加载已编译的宏
require CompilerInfoMacro

defmodule ExampleModule do
  def hello do
    "Hello from #{__MODULE__}!"
  end
  
  def test_macro do
    # 在函数内部调用宏
    require CompilerInfoMacro
    CompilerInfoMacro.print_compile_time_info(__MODULE__)
  end
end

# 调用函数来触发宏
ExampleModule.test_macro()

# 测试模块功能
IO.puts("测试模块功能:")
IO.puts(ExampleModule.hello())