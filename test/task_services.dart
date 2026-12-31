class TaskServices{

  bool isValidTask(String title){
    return title.trim().isNotEmpty;
  }
  int countTasks(List<String>tasks){
    return tasks.length;
  }
  bool isCompleted(bool status) {
    return status;
  }}
