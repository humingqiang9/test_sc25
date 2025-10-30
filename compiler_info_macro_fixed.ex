defmodule CompilerInfoMacro do
  @moduledoc """
  定义一个宏用于打印编译时信息，并将其保存到随机命名的.ex文件中
  """

  defmacro print_compile_time_info(module_name) do
    quote do
      # 获取当前时间戳作为随机文件名的一部分
      timestamp = System.system_time(:second)
      random_suffix = :rand.uniform(100000)
      filename = "compile_info_#{timestamp}_#{random_suffix}.ex"

      # 获取编译时信息
      module = unquote(module_name)
      file = __CALLER__.file
      line = __CALLER__.line
      timestamp_str = DateTime.utc_now() |> DateTime.to_string()
      node = Node.self()

      # 编译时信息
      compile_info = %{
        module: module,
        file: file,
        line: line,
        timestamp: timestamp_str,
        node: node
      }

      # 将信息保存到随机命名的文件中
      info_content = """
      # 编译时信息 - #{timestamp_str}
      # 模块: #{inspect(module)}
      # 文件: #{inspect(file)}
      # 行号: #{inspect(line)}
      # 节点: #{inspect(node)}

      # 编译信息映射
      compile_info = #{inspect(compile_info)}
      """

      File.write!(filename, info_content)

      IO.puts("编译时信息:")
      IO.puts("  模块: #{inspect(module)}")
      IO.puts("  文件: #{inspect(file)}")
      IO.puts("  行号: #{inspect(line)}")
      IO.puts("  时间戳: #{timestamp_str}")
      IO.puts("  节点: #{inspect(node)}")
      IO.puts("编译时信息已保存到文件: #{filename}")
    end
  end
end

# 示例使用
defmodule ExampleModule do
  require CompilerInfoMacro

  def hello do
    "Hello from #{__MODULE__}!"
  end
end

# 需要单独require宏
require CompilerInfoMacro
# 使用宏打印编译时信息
CompilerInfoMacro.print_compile_time_info(ExampleModule)

# 测试宏
IO.puts("测试模块功能:")
IO.puts(ExampleModule.hello())