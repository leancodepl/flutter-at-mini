public class TaskStore
{
    private readonly Lock _lock = new();
    private readonly List<TaskDto> _tasks =
    [
        new(1, "Install the .NET 10 SDK", IsDone: true),
        new(2, "Open Swagger UI", IsDone: false),
        new(3, "Generate the Dart client", IsDone: false),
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
            var task = new TaskDto(_tasks.Count + 1, title, IsDone: false);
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

            var task = _tasks[index] with { IsDone = true };
            _tasks[index] = task;
            return task;
        }
    }
}
