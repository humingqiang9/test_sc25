defmodule CompilerInfoMacro do
  @moduledoc """
  Defines a macro to print compilation-time information and save it to a randomly named .ex file.
  """

  defmacro print_compilation_info(message) do
    # 生成随机文件名
    random_suffix = :crypto.strong_rand_bytes(8) |> Base.encode16() |> String.downcase()
    filename = "compilation_info_#{random_suffix}.ex"
    
    # 获取当前模块和函数信息
    module = __CALLER__.module
    function = __CALLER__.function
    file = __CALLER__.file
    line = __CALLER__.line
    
    # 获取编译时信息
    timestamp_value = DateTime.utc_now() |> DateTime.to_iso8601()
    node_value = Node.self()
    elixir_version_value = System.version()
    otp_version_value = System.otp_release()
    
    # 创建要写入文件的内容
    file_content = """
    # Compilation Info File
    # Generated at: #{timestamp_value}
    
    %{
      message: #{inspect(message)},
      module: #{inspect(module)},
      function: #{inspect(function)},
      file: #{inspect(file)},
      line: #{inspect(line)},
      timestamp: "#{timestamp_value}",
      node: #{inspect(node_value)},
      elixir_version: "#{elixir_version_value}",
      otp_version: "#{otp_version_value}"
    }
    """
    
    # 打印编译时信息
    IO.puts("Compilation Info:")
    IO.puts("================")
    IO.puts("Message: #{inspect(message)}")
    IO.puts("Module: #{inspect(module)}")
    IO.puts("Function: #{inspect(function)}")
    IO.puts("File: #{inspect(file)}")
    IO.puts("Line: #{inspect(line)}")
    IO.puts("Timestamp: #{timestamp_value}")
    IO.puts("Node: #{inspect(node_value)}")
    IO.puts("Elixir Version: #{elixir_version_value}")
    IO.puts("OTP Version: #{otp_version_value}")
    IO.puts("================")
    
    # 将信息保存到随机命名的.ex文件
    File.write!(filename, file_content)
    IO.puts("Compilation info saved to: #{filename}")
    
    # 在宏中返回一个包含信息的映射
    quote do
      %{
        message: unquote(message),
        module: unquote(module),
        function: unquote(function),
        file: unquote(file),
        line: unquote(line),
        timestamp: unquote(timestamp_value),
        node: unquote(node_value),
        elixir_version: unquote(elixir_version_value),
        otp_version: unquote(otp_version_value)
      }
    end
  end
end