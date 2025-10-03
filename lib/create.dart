import 'package:flutter/material.dart';
import 'package:frontend/services/api.dart';

class CreateScreen extends StatefulWidget {
  @override
  CreateScreenState createState() => CreateScreenState();
}

class CreateScreenState extends State<CreateScreen> {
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

            // --- 2. Main Card Container and Centered Content ---
            Center(
              // Centers the entire card container horizontally and vertically
              child: Container(
                // Margin defines the visible area of the card on the screen
                margin: EdgeInsets.symmetric(
                  vertical: verticalMargin,
                  horizontal: horizontalMargin,
                ),
                child: Material(
                  elevation: 10,
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    // Allow the height to be determined by the content and margin
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors
                          .white, // Solid white card body for better contrast
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          margin: EdgeInsets.symmetric(
                            vertical: 90,
                            horizontal: 50,
                          ),
                          child: Column(
                            children: [
                              TextField(
                                controller: nameContorller,
                                decoration: InputDecoration(
                                  hintText: "Enter Name",
                                ),
                              ),
                              SizedBox(height: 10),

                              TextField(
                                controller: phoneController,
                            decoration: InputDecoration(
                                  hintText: "Enter Phone",
                                ),
                              ),
                              SizedBox(height: 10),

                              TextField(
                                controller: ageController,
                                decoration: InputDecoration(
                                  hintText: "Enter Age",
                                ),
                              ),
                              SizedBox(height: 10),
                              TextField(
                                controller: sexController,
                                decoration: InputDecoration(
                                  hintText: "Enter Sex",
                                ),
                              ),
                              SizedBox(height: 50),
                              ElevatedButton(
                                onPressed: () {
                                  var data ={
                                    "pname": nameContorller.text,
                                    "pphone": phoneController.text,
                                    "page": ageController.text,
                                    "psex": sexController.text,
                                  };
                                  Api.addPerson(data);
                                },
                                child: Text("Submit"),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
