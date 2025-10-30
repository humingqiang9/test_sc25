# Elixir concurrency demonstration using processes

defmodule ConcurrencyDemo do
  # Function to run in a process that sends a message after a delay
  def worker(name, delay) do
    Process.sleep(delay)
    IO.puts("Worker #{name} finished after #{delay}ms")
    send(self(), {:result, name, delay})
  end

  # Function to demonstrate message passing between processes
  def message_receiver do
    receive do
      {:result, name, delay} ->
        IO.puts("Received message from #{name} who slept for #{delay}ms")
      after
        5000 -> 
          IO.puts("Timeout: No messages received within 5 seconds")
    end
  end

  # Function to demonstrate spawning multiple processes
  def run_multiple_processes do
    IO.puts("Starting multiple processes...")
    
    # Spawn 5 processes with different delays
    processes = for i <- 1..5 do
      spawn(__MODULE__, :worker, ["Process-#{i}", Enum.random(1000..3000)])
    end
    
    # Wait for all processes to complete by receiving messages
    for _ <- processes do
      message_receiver()
    end
    
    IO.puts("All processes completed!")
  end

  # Function to demonstrate a process that maintains state
  def counter(initial_value) do
    receive do
      {:increment, sender} ->
        send(sender, {:new_value, initial_value + 1})
        counter(initial_value + 1)
      {:get_value, sender} ->
        send(sender, {:current_value, initial_value})
        counter(initial_value)
      :stop ->
        IO.puts("Counter stopping")
    after
      10000 -> 
        IO.puts("Counter timed out")
    end
  end

  # Main function to run all demonstrations
  def main do
    IO.puts("=== Elixir Concurrency Demo ===")
    
    # Demonstrate multiple processes running concurrently
    run_multiple_processes()
    
    IO.puts("\n=== Process State Demo ===")
    # Spawn a counter process
    counter_pid = spawn(__MODULE__, :counter, [0])
    
    # Send messages to increment the counter
    send(counter_pid, {:increment, self()})
    receive do
      {:new_value, value} -> 
        IO.puts("Counter incremented to: #{value}")
    end
    
    send(counter_pid, {:get_value, self()})
    receive do
      {:current_value, value} -> 
        IO.puts("Current counter value: #{value}")
    end
    
    send(counter_pid, {:increment, self()})
    receive do
      {:new_value, value} -> 
        IO.puts("Counter incremented to: #{value}")
    end
    
    # Stop the counter process
    send(counter_pid, :stop)
    
    IO.puts("\nDemo completed!")
  end
end

# Run the demo
ConcurrencyDemo.main()