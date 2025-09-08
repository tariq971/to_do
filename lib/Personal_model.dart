
class Personal{

  String id;
  String task;
  Personal(
    this.id,
    this.task,
);
    static Personal fromMap(Map<String,dynamic>map){
      Personal p= Personal(map["id"],map["task"]);
      return p;
    }
    Map<String,dynamic>toMap(){
      return{
        "id":id,
        "task":task,
      };
    }
}