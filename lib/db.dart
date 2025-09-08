
import 'package:cloud_firestore/cloud_firestore.dart';

class DatabaseService{

   Future addPersonalTask(Map<String,dynamic>userPersonalMap,String id)async {
   return await  FirebaseFirestore.instance.collection("Personal").doc(id).set(userPersonalMap);
}

Future addUniversityTask(Map<String,dynamic>userUniversityMap,String id) async {
     return await FirebaseFirestore.instance.collection("University").doc(id).set(userUniversityMap);
}
Future addOfficeTask(Map<String,dynamic>userOfficeMap,String id) async {
     return await FirebaseFirestore.instance.collection("Office").doc(id).set(userOfficeMap);
}
Future<Stream<QuerySnapshot>>getTask(String task) async {
     return await FirebaseFirestore.instance.collection(task).snapshots();
}

}