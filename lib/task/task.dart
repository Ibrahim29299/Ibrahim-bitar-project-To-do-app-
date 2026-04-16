class MyTask {
  String title;
  bool isDone;
  bool isPaused; 
  int seconds;

  MyTask({
    required this.title,
    this.isDone = false,
    this.isPaused = false,
    this.seconds = 0,
  });
}
