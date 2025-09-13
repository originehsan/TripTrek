import 'package:flutter/material.dart';


class RoutePage extends StatelessWidget {
  const RoutePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     backgroundColor: const Color(0xFFF0F8F0),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 50),

            // 🔹 Top Container with fields (using Material elevation)
            Material(
              elevation: 1,
              borderRadius: BorderRadius.circular(16),
              
              child: Container(

               
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                   border: Border.all(
          color: const Color.fromARGB(255, 130, 180, 132), // green outline
          width: 1.5,
        ),
                ),
                child: Column(
                  children: [
                    // Starting Point Field
                    TextField(
                      decoration: InputDecoration(
                        prefixIcon: const Icon(
                          Icons.map,
                          color: Color(0xFF267155),
                        ),
                        hintText: "Starting Point",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: Color.fromARGB(255, 137, 137, 137),
                            width: 4,
                          ),
                        ),
                        filled: true,
                        fillColor: Colors.grey[300],
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    // Destination Field
                    TextField(
                      decoration: InputDecoration(
                        prefixIcon: const Icon(
                          Icons.location_on,
                          color: Color(0xFF267155),
                        ),
                        hintText: "Destination",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                           borderSide: const BorderSide(
                            color: Color.fromARGB(255, 137, 137, 137),
                            width: 4,
                           )
                        ),
                      filled: true,
                        fillColor: Colors.grey[300],
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),

                    // Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          backgroundColor: Color(0xFF267155),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () {},
                        child: const Text(
                          "Start Trip Tracking",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            // 🔹 Text after top container
            const Text(
              "Your Journey Preview",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 15),

            // 🔹 Image Container (using Material elevation)
            Material(
              elevation: 1, // controls shadow/elevation
              borderRadius: BorderRadius.circular(16),
              clipBehavior:
                  Clip.antiAlias, // ensures children respect border radius
              child: Container(
                height: 200,
                width: double.infinity,
                color: Colors.white, // optional background
                child: Image.asset(
                  'assets/images/ScreenShotmap.png.png', // your PNG image
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                ),
              ),
            ),
            const SizedBox(height: 30),

            // 🔹 Another Text
            const Text(
              "Popular Destinations",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            // 🔹 Four Small Containers (2x2 Grid)
            const SizedBox(height: 15),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              padding: EdgeInsets.zero, // remove default padding
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 1.5,
              children: [
                buildOptionCard("Kochi Airport ", "45 mins"),
                buildOptionCard("Mattancheery", "55 mins"),
                buildOptionCard("Fort Kochi ", "35 mins"),
                buildOptionCard("Kakkanad", "50 mins"),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 Small option card builder (Material with elevation)
  Widget buildOptionCard(String title, String subtitle) {
    return Material(
      elevation: 1,
      borderRadius: BorderRadius.circular(12),
       
      child: Container(
        padding: const EdgeInsets.all(12),
       decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color.fromARGB(255, 130, 180, 132), // green outline
          width: 1.5,
        ),
       ),
        child: Center(
          // centers content vertically and horizontally
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment:
                CrossAxisAlignment.start, // text starts at same vertical line
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                subtitle,
                style: TextStyle(fontSize: 13, color: Colors.grey[600]),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
