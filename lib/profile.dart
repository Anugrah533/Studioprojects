import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:project1/location.dart';

class profilepage extends StatefulWidget {
  const profilepage({super.key});

  @override
  State<profilepage> createState() => _profilepageState();
}

class _profilepageState extends State<profilepage> {
  File? _imageFile;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    final XFile? pickedFile =
    await _picker.pickImage(source: ImageSource.gallery); // or ImageSource.camera

    if (pickedFile != null) {
      setState(() {
        _imageFile = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('My Profile'),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          // Profile Avatar with Picker
          GestureDetector(
            onTap: _pickImage,
            child: CircleAvatar(
              radius: 50,
              backgroundImage: _imageFile != null
                  ? FileImage(_imageFile!)
                  : const NetworkImage('https://i.pravatar.cc/150?img=3') as ImageProvider,
              child: Align(
                alignment: Alignment.bottomRight,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                  child: const Icon(Icons.camera_alt, size: 18, color: Colors.orange),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Anugrah Hithesh',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const Text(
            'anugrah@email.com',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 20),
          const Divider(),

          Expanded(
            child: ListView(
              children: [
                _buildOption(Icons.receipt_long, 'My Orders', () {
                  // Navigator.push(context, MaterialPageRoute(builder: (_) => MyOrdersPage()));
                }),
                _buildOption(Icons.favorite, 'Favorites', () {
                  // Navigator.push(context, MaterialPageRoute(builder: (_) => FavoritesPage()));
                }),
                _buildOption(Icons.location_on, 'Saved Addresses', () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => location()));
                }),
                _buildOption(Icons.payment, 'Payment Methods', () {
                  // Navigator.push(context, MaterialPageRoute(builder: (_) => PaymentMethodsPage()));
                }),
                _buildOption(Icons.settings, 'Settings', () {
                  // Navigator.push(context, MaterialPageRoute(builder: (_) => SettingsPage()));
                }),
                _buildOption(Icons.logout, 'Logout', () {
                  // Optional: Add logout confirmation
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text("Logout"),
                      content: const Text("Are you sure you want to log out?"),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text("Cancel"),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                            // Navigate to login or landing page
                            // Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => LoginPage()));
                          },
                          child: const Text("Logout"),
                        ),
                      ],
                    ),
                  );
                }),
              ],
            ),
          ),

        ],
      ),
    );
  }

  Widget _buildOption(IconData icon, String title,VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.green),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
}
