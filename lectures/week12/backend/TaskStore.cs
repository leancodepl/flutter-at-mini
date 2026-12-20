public class TaskStore
{
    private readonly Lock _lock = new();
    private readonly List<TaskDto> _tasks =
    [
        new(1, "Install the .NET 10 SDK", CompletedAt: DateTime.UtcNow),
        new(2, "Open Swagger UI", CompletedAt: null),
        new(3, "Generate the Dart client", CompletedAt: null),
    ];

    public IReadOnlyList<TaskDto> All()
    {
        lock (_lock)
        {
            return [.. _tasks];
        }
    }

    public TaskDto? Find(int id)
    {
        lock (_lock)
        {
            return _tasks.Find(task => task.Id == id);
        }
    }

    public TaskDto Add(string title)
    {
        lock (_lock)
        {
            var task = new TaskDto(_tasks.Count + 1, title, CompletedAt: null);
            _tasks.Add(task);
            return task;
        }
    }

    public TaskDto? Complete(int id)
    {
        lock (_lock)
        {
            var index = _tasks.FindIndex(task => task.Id == id);
            if (index < 0)
            {
                return null;
            }

            var task = _tasks[index];
            if (task.CompletedAt is null)
            {
                task = task with { CompletedAt = DateTime.UtcNow };
                _tasks[index] = task;
            }

            return task;
        }
    }
}
