# humingqiang9-test_sc25

# Elixir 编译时信息宏

## 说明

`compile_info_macro.ex` 文件包含一个名为 `CompileInfoMacro` 的模块，其中定义了一个宏 `print_compile_info`，用于在编译时收集并保存信息。

## 功能

- 定义了一个宏，可以捕获编译时信息
- 信息包括文件名、模块名、函数名、行号、自定义消息和时间戳
- 将这些信息保存到随机命名的 `.ex` 文件中
- 在编译时打印信息到控制台

## 使用方法

1. 首先需要安装 Elixir 环境
2. 将 `compile_info_macro.ex` 文件包含到你的项目中
3. 在需要捕获编译时信息的地方使用宏

## 示例代码

```elixir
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
```

## 宏的工作原理

1. `print_compile_info/1` 宏在编译时执行
2. 使用 `__CALLER__` 获取调用上下文信息
3. 生成一个包含时间戳和随机数的唯一文件名
4. 将编译时信息格式化并写入文件
5. 同时在编译时输出信息到控制台

## 文件内容

`compile_info_macro.ex` 文件已经创建，包含完整的宏定义和示例代码。