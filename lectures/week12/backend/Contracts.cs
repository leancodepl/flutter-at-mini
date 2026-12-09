public record TaskDto(int Id, string Title, bool IsDone);

public record CreateTaskRequest(string Title);
