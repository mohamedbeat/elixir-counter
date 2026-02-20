# Supervisors

this is a small app using agents for state and supervisors for managing processes startup

```elixir
# Get the counter's PID
pid = Process.whereis(CounterApp.Counter)
IO.puts("Counter PID: #{inspect(pid)}")

# kill it (simulate a crash)
Process.exit(pid, :kill)

# check if it's still working!
CounterApp.Counter.get()
# Output: 0 (it was restarted by the supervisor with initial state 0)

# Get the new PID - it should be different
new_pid = Process.whereis(CounterApp.Counter)
IO.puts("New PID: #{inspect(new_pid)}")
IO.puts("Original PID: #{inspect(pid)}")
# They'll be different!
```

