typedef Task = ({int id, String title, DateTime? completedAt});

extension TaskStatus on Task {
  bool get isDone => completedAt != null;
}
