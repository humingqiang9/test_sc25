defmodule CompileInfoMacro do
  @moduledoc """
  定义一个宏来打印编译时信息并保存到随机命名的.ex文件中
  """

  defmacro print_compile_info(message) do
    # 获取当前时间戳作为部分文件名
    timestamp = System.system_time(:second)
    # 生成随机数作为文件名的一部分
    random_part = :rand.uniform(1000000)
    filename = "compile_info_#{timestamp}_#{random_part}.ex"

    # 编译时信息
    compile_info = %{
      file: __CALLER__.file,
      module: __CALLER__.module,
      function: __CALLER__.function,
      line: __CALLER__.line,
      message: unquote(message),
      timestamp: DateTime.utc_now()
    }

    # 将信息格式化为字符串
    info_string = """
    # 编译时信息
    File: #{inspect(compile_info.file)}
    Module: #{inspect(compile_info.module)}
    Function: #{inspect(compile_info.function)}
    Line: #{inspect(compile_info.line)}
    Message: #{inspect(compile_info.message)}
    Timestamp: #{inspect(compile_info.timestamp)}
    """

    # 将信息写入文件
    File.write(filename, info_string)

    quote do
      IO.puts("Compile-time info saved to: #{unquote(filename)}")
      IO.inspect(unquote(Macro.escape(compile_info)), label: "Compile-time info")
    end
  end

  defmacro print_compile_info() do
    quote do
      CompileInfoMacro.print_compile_info("No message provided")
    end
  end
end

# 示例使用
defmodule TestModule do
  require CompileInfoMacro

  def test_function do
    CompileInfoMacro.print_compile_info("Testing compile info macro")
    :ok
  end

  def another_test do
    CompileInfoMacro.print_compile_info()
    :done
  end
end