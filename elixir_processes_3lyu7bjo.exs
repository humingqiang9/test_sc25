# Elixir Processes and Concurrency Example
# This file demonstrates various aspects of process-based concurrency in Elixir

defmodule ProcessExample do
  # Producer process that generates numbers
  def producer(0, parent_pid), do: send(parent_pid, {:done, self()})

  def producer(count, parent_pid) do
    send(parent_pid, {:number, count, self()})
    Process.sleep(500)  # Simulate some work
    producer(count - 1, parent_pid)
  end

  # Consumer process that processes received data
  def consumer do
    receive do
      {:number, number, producer_pid} ->
        IO.puts("Consumer received #{number} from #{inspect(producer_pid)}")
        processed_value = number * 2
        send(producer_pid, {:processed, processed_value})
        consumer()
      {:done, producer_pid} ->
        IO.puts("Consumer received done message from #{inspect(producer_pid)}")
    after
      2000 ->
        IO.puts("Consumer timed out")
    end
  end

  # Function to demonstrate links between processes
  def linked_worker(name) do
    Process.sleep(2000)
    IO.puts("Linked worker #{name} finishing...")
    if name == "crash" do
      raise "Intentional crash in #{name}"
    else
      IO.puts("Linked worker #{name} completed successfully")
    end
  end

  # Function to demonstrate monitoring (safer than linking)
  def monitored_worker(name) do
    Process.sleep(1500)
    IO.puts("Monitored worker #{name} finishing...")
    exit(:normal)
  end

  # Main function to run the examples
  def run_examples do
    IO.puts("=== Elixir Process Examples ===\n")

    # Example 1: Message passing between processes
    IO.puts("1. Message Passing Example:")
    consumer_pid = spawn(__MODULE__, :consumer, [])
    producer_pid = spawn(__MODULE__, :producer, [3, consumer_pid])
    
    # Wait for processes to finish
    Process.sleep(3000)
    IO.puts("")

    # Example 2: Process links
    IO.puts("2. Process Links Example:")
    parent = self()
    
    link_pid = spawn_link(__MODULE__, :linked_worker, ["normal"])
    trap_link_pid = spawn(__MODULE__, fn -> 
      Process.flag(:trap_exit, true)
      send(parent, {:trap_started, self()})
      linked_worker("crash")
    end)
    
    # Wait for linked processes
    receive do
      {:trap_started, _pid} -> :ok
    after
      1000 -> :timeout
    end
    
    Process.sleep(3000)
    IO.puts("")

    # Example 3: Process monitoring
    IO.puts("3. Process Monitoring Example:")
    monitor_pid = spawn(__MODULE__, :monitored_worker, ["monitor"])
    ref = Process.monitor(monitor_pid)
    
    receive do
      {:DOWN, ^ref, :process, _object, reason} ->
        IO.puts("Monitor received DOWN message with reason: #{reason}")
    after
      3000 ->
        IO.puts("Monitor timed out")
    end
    
    IO.puts("")

    # Example 4: Process registry and name registration
    IO.puts("4. Named Processes Example:")
    # Register a process with a name
    named_pid = spawn(fn -> 
      Process.register(self(), :my_named_process)
      loop_with_state(0)
    end)
    
    # Allow some time for registration
    Process.sleep(100)
    
    # Send a message to the named process
    send(:my_named_process, {:increment, self()})
    receive do
      {:new_value, value} -> 
        IO.puts("Named process returned value: #{value}")
    end
    
    send(:my_named_process, :stop)
    IO.puts("")
    
    IO.puts("All examples completed!")
  end

  # Helper function for the named process example
  defp loop_with_state(count) do
    receive do
      {:increment, sender} ->
        new_count = count + 1
        send(sender, {:new_value, new_count})
        loop_with_state(new_count)
      :stop ->
        :ok
    end
  end
end

# Run the examples
ProcessExample.run_examples()