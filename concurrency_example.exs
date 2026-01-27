defmodule ConcurrencyExample do
  # Processo que simula um worker trabalhando
  def worker(id, message) do
    receive do
      :start ->
        IO.puts("Worker #{id} started: #{message}")
        work_loop(id)
      stop ->
        IO.puts("Worker #{id} stopped")
    end
  end

  defp work_loop(id) do
    receive do
      {:task, data} ->
        IO.puts("Worker #{id} processing: #{data}")
        :timer.sleep(1000)
        IO.puts("Worker #{id} finished processing: #{data}")
        work_loop(id)
      stop ->
        IO.puts("Worker #{id} stopped during work")
    end
  end

  # Processo que gerencia workers
  def manager(num_workers) do
    IO.puts("Starting manager with #{num_workers} workers")
    
    # Criar lista de PIDs dos workers
    workers = Enum.map(1..num_workers, fn id ->
      spawn(__MODULE__, :worker, [id, "Message from manager"])
    end)

    # Enviar tarefas para os workers em round-robin
    send_tasks(workers, 1)

    receive do
      :stop -> 
        Enum.each(workers, &(&1))
        IO.puts("Manager stopped")
    end
  end

  defp send_tasks([], _counter), do: :done
  defp send_tasks([pid | rest], counter) do
    pid <- {:task, "Task ##{counter}"}
    :timer.sleep(500)
    send_tasks(rest ++ [pid], counter + 1)
  end

  # Processo com monitoramento (linking)
  def monitored_process(name) do
    process_id = self()
    IO.puts("#{name} started with PID: #{inspect(process_id)}")

    receive do
      {:parent, parent_pid} ->
        Process.link(parent_pid)
        IO.puts("#{name} linked to parent: #{inspect(parent_pid)}")
        loop(name)
      stop ->
        IO.puts("#{name} received stop signal")
    end
  end

  defp loop(name) do
    receive do
      {:message, msg} ->
        IO.puts("#{name} received: #{msg}")
        loop(name)
      stop ->
        IO.puts("#{name} stopping gracefully")
    end
  end

  # Exemplo de uso com spawn_monitor
  def start_with_monitor(name) do
    {pid, ref} = spawn_monitor(__MODULE__, :monitored_process, [name])
    
    receive do
      {:DOWN, ^ref, _, _, _} ->
        IO.puts("Process #{name} has terminated")
    after
      3000 ->
        IO.puts("No termination signal yet")
    end
    
    pid
  end
end

# Iniciar o sistema
IO.puts("=== Concurrency Example in Elixir ===\n")

# Exemplo 1: Workers simples
IO.puts("Example 1: Creating workers")
worker1 = spawn(ConcurrencyExample, :worker, [1, "Hello from worker 1"])
send(worker1, :start)
send(worker1, {:task, "Important task"})
send(worker1, {:task, "Another task"})

# Exemplo 2: Manager e vários workers
IO.puts("\nExample 2: Manager with multiple workers")
manager_pid = spawn(ConcurrencyExample, :manager, [3])

# Exemplo 3: Processos monitorados
IO.puts("\nExample 3: Monitored processes")
monitored_pid = ConcurrencyExample.start_with_monitor("MonitoredProcess")

# Manter o programa rodando por alguns segundos
IO.puts("\nWaiting for processes to complete...")
:timer.sleep(5000)

IO.puts("\n=== All examples completed ===")
