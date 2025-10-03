import 'package:flutter/material.dart';
import 'package:frontend/create.dart';
import 'package:frontend/display.dart';

class HomePage extends StatefulWidget {
  @override
  HomePageState createState() => HomePageState();
}

class HomePageState extends State<HomePage> {
  
  @override
  Widget build(BuildContext context) {
    // Defined margins for clarity and easy adjustment
    final double verticalMargin = 100.0;
    final double horizontalMargin = 50.0;

    // Define the button style once to reuse for all four buttons
    final ButtonStyle buttonStyle = ElevatedButton.styleFrom(
      backgroundColor: Colors.blue.shade500, // Solid blue color for all buttons
      minimumSize: const Size(double.infinity, 48), // Fill SizedBox width, fixed height
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      elevation: 4,
      padding: const EdgeInsets.symmetric(vertical: 10),
    );

    const TextStyle labelStyle = TextStyle(
      color: Colors.white, 
      fontSize: 16, 
      fontWeight: FontWeight.bold
    );

    return Scaffold(
      body: Container(
        child: Stack(
          children: [
            // --- 1. Background Gradient (No change) ---
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [
                  Colors.blue.shade100!,
                  Colors.greenAccent.shade100!,
                ]),
              ),
            ),

            // --- 2. Main Card Container and Centered Content ---
            Center( // Centers the entire card container horizontally and vertically
              child: Container(
                // Margin defines the visible area of the card on the screen
                margin: EdgeInsets.symmetric(
                    vertical: verticalMargin, horizontal: horizontalMargin),
                child: Material(
                  elevation: 10,
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    // Allow the height to be determined by the content and margin
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.white, // Solid white card body for better contrast
                    ),
                    
                    // Center the button content block inside the card
                    child: Center(
                      child: Column(
                        // Center the children vertically within the available height
                        mainAxisAlignment: MainAxisAlignment.center,
                        // Ensure the Column stretches to fill the card's height
                        mainAxisSize: MainAxisSize.max, 
                        children: [
                          // Button 1: CREATE (Replaced _buildCrudButton)
                          SizedBox(
                            width: 200, 
                            child: ElevatedButton.icon(
                              onPressed: () {
                                Navigator.push(context, MaterialPageRoute(builder: (_)=>CreateScreen()));
                              },
                              icon: const Icon(Icons.edit, color: Colors.white),
                              label: const Text("CREATE", style: labelStyle),
                              style: buttonStyle,
                            ),
                          ),
                          const SizedBox(height: 16),
                          
                          // Button 2: READ (Replaced _buildCrudButton)
                          SizedBox(
                            width: 200, 
                            child: ElevatedButton.icon(
                              onPressed: () {
                                Navigator.of(context).push(MaterialPageRoute(builder: (_)=>displayScreen()));
                              },
                              icon: const Icon(Icons.arrow_forward, color: Colors.white),
                              label: const Text("READ", style: labelStyle),
                              style: buttonStyle,
                            ),
                          ),
                          const SizedBox(height: 16),
                          
                          // Button 3: UPDATE (Replaced _buildCrudButton)
                          SizedBox(
                            width: 200, 
                            child: ElevatedButton.icon(
                              onPressed: () {},
                              icon: const Icon(Icons.update, color: Colors.white),
                              label: const Text("UPDATE", style: labelStyle),
                              style: buttonStyle,
                            ),
                          ),
                          const SizedBox(height: 16),
                          
                          // Button 4: DELETE (Replaced _buildCrudButton)
                          SizedBox(
                            width: 200, 
                            child: ElevatedButton.icon(
                              onPressed: () {},
                              icon: const Icon(Icons.delete, color: Colors.white),
                              label: const Text("DELETE", style: labelStyle),
                              style: buttonStyle,
                            ),
                          ),
                        ],
                      ),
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
