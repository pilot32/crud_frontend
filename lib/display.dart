import 'package:flutter/material.dart';
import 'package:frontend/person_model.dart';
import 'package:frontend/services/api.dart';
//-----------------------------------------------FOR THE GET API------------------------------------------------------------------------------------------
class displayScreen extends StatefulWidget {
  @override
  displayScreenState createState() => displayScreenState();
}

class displayScreenState extends State<displayScreen> {
  var nameContorller = TextEditingController();
  var phoneController=TextEditingController();
  var ageController=TextEditingController();
  var sexController=TextEditingController();
  @override
  Widget build(BuildContext context) {
    // Defined margins for clarity and easy adjustment
    final double verticalMargin = 100.0;
    final double horizontalMargin = 50.0;

    // Define the button style once to reuse for all four buttons
    final ButtonStyle buttonStyle = ElevatedButton.styleFrom(
      backgroundColor: Colors.blue.shade500, // Solid blue color for all buttons
      minimumSize: const Size(
        double.infinity,
        48,
      ), // Fill SizedBox width, fixed height
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      elevation: 4,
      padding: const EdgeInsets.symmetric(vertical: 10),
    );

    const TextStyle labelStyle = TextStyle(
      color: Colors.white,
      fontSize: 16,
      fontWeight: FontWeight.bold,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text("Create"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        child: Stack(
          children: [
            // --- 1. Background Gradient (No change) ---
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue.shade100!, Colors.greenAccent.shade100!],
                ),
              ),
            ),
              Container(
                child: FutureBuilder( builder: (BuildContext context , AsyncSnapshot snapshot){
                  if(snapshot.hasData){
                    List<Person> pdata = snapshot.data;
                    return
                        ListView.builder(
                            itemCount: pdata.length,
                            itemBuilder: (BuildContext context,int index){
                              return ListTile(
                                leading: Icon(Icons.person,size: 35,),
                                title: Text("Name : ${pdata[index].name}"),
                                subtitle: Text("Phone : ${pdata[index].phone}"),
                                trailing: Text("Age : ${pdata[index].age}"),
                              );
                            }


                        );

                  }
                  else{
                    return Center(
                      child: Text("NO DATA FOUND!" ,style: TextStyle(
                        fontSize: 300,
                        fontWeight: FontWeight.bold
                      )),
                    );
                  }




                }, future: null,),
              )
            
            
            
          ],
        ),
      ),
    );
  }
}
