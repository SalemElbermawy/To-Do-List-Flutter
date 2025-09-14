class AddTask {
  final String name;
  bool isDone;
  AddTask({required this.name,  this.isDone = false});
  void doneChange() {
    isDone = !isDone;
  }
}
