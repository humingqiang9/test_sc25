defmodule CompilerInfoMacro do
  @moduledoc """
  定义一个宏用于打印编译时信息，并将其保存到随机命名的.ex文件中
  """

  defmacro print_compile_time_info(module_name) do
    # 获取当前时间戳作为随机文件名的一部分
    timestamp = System.system_time(:second)
    random_suffix = :rand.uniform(100000)
    filename = "compile_info_#{timestamp}_#{random_suffix}.ex"
    
    # 编译时信息
    compile_info = %{
      module: module_name,
      file: __CALLER__.file,
      line: __CALLER__.line,
      timestamp: DateTime.utc_now() |> DateTime.to_string(),
      node: Node.self()
    }
    
    # 将信息保存到随机命名的文件中
    File.write!(filename, """
    # 编译时信息 - #{compile_info.timestamp}
    # 模块: #{inspect(compile_info.module)}
    # 文件: #{compile_info.file}
    # 行号: #{compile_info.line}
    # 节点: #{inspect(compile_info.node)}
    
    # 编译信息映射
    compile_info = unquote(Macro.escape(compile_info))
    """)
    
    quote do
      IO.puts("编译时信息:")
      IO.puts("  模块: #{inspect(unquote(module_name))}")
      IO.puts("  文件: #{__CALLER__.file}")
      IO.puts("  行号: #{__CALLER__.line}")
      IO.puts("  时间戳: #{DateTime.utc_now() |> DateTime.to_string()}")
      IO.puts("  节点: #{inspect(Node.self())}")
      IO.puts("编译时信息已保存到文件: #{unquote(filename)}")
    end
  end
end

# 示例使用
defmodule ExampleModule do
  require CompilerInfoMacro
  
  # 使用宏打印编译时信息
  CompilerInfoMacro.print_compile_time_info(__MODULE__)
  
  def hello do
    "Hello from #{__MODULE__}!"
  end
end