import 'package:flutter/material.dart';

class location extends StatefulWidget {
  const location({super.key});

  @override
  State<location> createState() => _locationState();

}

class _locationState extends State<location> {
  final List<Map<String, String>> savedLocations = [
    {"title": "Home", "subtitle": "221B Baker Street, London"},
    {"title": "Office", "subtitle": "Tech Park, Bangalore"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Select Location"),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Search Bar
            TextField(
              decoration: InputDecoration(
                hintText: "Search for area, street name...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                fillColor: Colors.grey[200],
                filled: true,
              ),
            ),
            const SizedBox(height: 20),

            // Use Current Location
            ListTile(
              tileColor: Colors.green[50],
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              leading: const Icon(Icons.my_location, color: Colors.green),
              title: const Text("Use Current Location"),
              onTap: () {
                // Add current location fetching logic
              },
            ),
            const SizedBox(height: 20),

            // Saved Locations
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Saved Locations",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
            const SizedBox(height: 10),

            Expanded(
              child: ListView.builder(
                itemCount: savedLocations.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: const Icon(Icons.location_on, color: Colors.green),
                    title: Text(savedLocations[index]["title"]!),
                    subtitle: Text(savedLocations[index]["subtitle"]!),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      // Add logic to set selected location
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
