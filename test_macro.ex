defmodule TestModule do
  import CompilerInfoMacro

  def test_function do
    print_compilation_info("This is a test compilation message")
    :ok
  end

  def another_test do
    print_compilation_info("Another compilation message")
    :done
  end
end