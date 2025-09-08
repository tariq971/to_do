import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:random_string/random_string.dart';
import 'db.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool personal = true, university = false, office = false;
  bool suggest = false;
  Stream?todoStream;

  getonTheLoad() async {
    todoStream=await DatabaseService().getTask(personal?"Personal":university?"University":"Office");
  setState(() {

  });
  }

  @override
  void initState(){
    getonTheLoad();
    super.initState();
  }
  Widget getWork(){
    return StreamBuilder(stream: (todoStream), builder: (context,AsyncSnapshot snapshot){
      return snapshot.hasData ?
          Expanded(
            
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index){
                DocumentSnapshot docSnap=snapshot.data.docs[index];
                final data=docSnap.data() as Map<String,dynamic>?;
                return  CheckboxListTile(
                  activeColor: Colors.green,
                  title: Text(docSnap["work"] ?? ""),
                  value:data !=null && data.containsKey("Yes") ? docSnap["Yes"]:false,
                  onChanged: (newValue) async {
                    String collection=personal? "Personal":university?"University":"Office";
                    await FirebaseFirestore.instance.collection(collection).doc(docSnap["id"]).update(
                        {
                          "Yes":newValue
                        });
                  },
                  controlAffinity: ListTileControlAffinity.leading,
                );
              },
              itemCount:snapshot.data.docs.length ,),
            ),
          ):Center(child: CircularProgressIndicator());
    });
  }



  var textController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          openBox();
        },
        child: Icon(Icons.add, color: Colors.blue),
      ),
      appBar: AppBar(title: Text("To Do App")),
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.green, Colors.white, Colors.yellow, Colors.orange],
            begin: Alignment.topRight,
            end: Alignment.topLeft,
          ),
        ),
        child: Column(
          children: [
            Container(
              child: Text(
                "Hiiii",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 20),
            Container(
              child: Text(
                "M Tariq",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 20),
            Container(
              child: Text(
                "Let Start the work",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 60),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                personal
                    ? Material(
                        elevation: 7,
                        borderRadius: BorderRadius.circular(18),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.green.shade200,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Text(
                            "Personal",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      )
                    : GestureDetector(
                        onTap: ()async {

                          setState(()  {
                            personal = true;
                            university = false;
                            office = false;

                          });
                          await getonTheLoad();
                        },
                        child: Text("Personal", style: TextStyle(fontSize: 20)),
                      ),

                university
                    ? Material(
                        elevation: 7,
                        borderRadius: BorderRadius.circular(18),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.green.shade200,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Text(
                            "University",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      )
                    : GestureDetector(
                        onTap: () async {

                          setState(() {
                            personal = false;
                            university = true;
                            office = false;
                          });
                          await getonTheLoad();
                        },
                        child: Text(
                          "University",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                office
                    ? Material(
                        elevation: 7,
                        borderRadius: BorderRadius.circular(18),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.green.shade200,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Text(
                            "Office",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      )
                    : GestureDetector(
                        onTap: () async {

                          setState(() {
                            personal = false;
                            university = false;
                            office = true;
                          });
                          await getonTheLoad();
                        },
                        child: Text("Office", style: TextStyle(fontSize: 18)),
                      ),
              ],
            ),
            SizedBox(height: 30),

          getWork(),
          ],
        ),
      ),
    );
  }

   Future openBox() {
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: SingleChildScrollView(
          padding: EdgeInsets.all(25),
          child: Container(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Icon(Icons.cancel),
                    ),
                    SizedBox(width: 20),
                    Text("Enter data"),
                  ],
                ),
                SizedBox(height: 20),
                Container(
                  child: TextField(
                    controller: textController,
                    decoration: InputDecoration(
                      label: Text("Enter data"),
                      border: OutlineInputBorder(),
                      hintText: "fill the data",
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Container(
                  width: 50,
                  decoration: BoxDecoration(
                    color: Colors.amber,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Center(
                    child: MaterialButton(

                      onPressed: () {
                        String task=textController.text.trim();
                        String id=randomAlphaNumeric(10);
                        if(task.isNotEmpty){
                        Map<String,dynamic>userTodo={
                          "work":textController.text,
                          "id":id,
                          "Yes":false,

                        };
                        if(
                        personal){DatabaseService().addPersonalTask(userTodo,id);}
                        else if(
                            university){DatabaseService().addUniversityTask(userTodo, id);}
                        else if(
                                office){DatabaseService().addOfficeTask(userTodo, id);}
                        Navigator.pop(context);
                        textController.clear();}
                        else{
                          ScaffoldMessenger.of(context)
                              .showSnackBar(SnackBar(content: Text("add some text")));
                        }
                      },
                      child: Text("Add"),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
