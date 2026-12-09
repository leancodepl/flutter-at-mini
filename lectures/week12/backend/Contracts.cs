public record TaskDto(int Id, string Title, DateTime? CompletedAt);

public record CreateTaskRequest(string Title);
