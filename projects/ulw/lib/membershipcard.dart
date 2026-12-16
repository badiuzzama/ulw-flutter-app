import 'package:flutter/material.dart';

class Membershipcard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade900, // Set app bar background color
        iconTheme: IconThemeData(color: Colors.white),
        title: Text(
          'ULW OPS APP',
          style: TextStyle(color: Colors.white), // Set title text color
        ),
        centerTitle: true, // Center the title horizontally
        automaticallyImplyLeading: true, // Show leading icon (back button)
        actions: [
          PopupMenuButton(
            icon: Icon(
              Icons.menu,
              // Customize the icon size and color as needed
              size: 24,
              color: Colors.white,
            ),
            tooltip: 'PROFILE',
            itemBuilder: (BuildContext context) {
              return [
                PopupMenuItem(
                  child: Text(
                    'PROFILE',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  enabled: false, // Disable selection
                ),
                PopupMenuItem(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Message Center',
                        style: TextStyle(color: Colors.black), // Set text color to black
                      ),
                      Container(
                        padding: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.red, // Set circle color to red
                        ),
                        child: Text(
                          '5', // Replace '5' with your actual count
                          style: TextStyle(color: Colors.white), // Set text color to white
                        ),
                      ),
                    ],
                  ),
                  value: 'message',
                ),
                PopupMenuItem(
                  child: Text('News'),
                  value: 'item2',
                ),
                PopupMenuItem(
                  child: Text('Events'),
                  value: 'item3',
                ),
                PopupMenuItem(
                  child: Text('Membership Card'),
                  value: 'membershipcard',
                ),
                PopupMenuItem(
                  child: Text('QR Code'),
                  value: 'qrcode',
                ),
                PopupMenuItem(
                  child: Text('Pay Dues'),
                  value: 'abc',
                ),
                PopupMenuItem(
                  child: Text('Change of Address'),
                  value: 'item7',
                ),
                PopupMenuItem(
                  child: Text('Certifications'),
                  value: 'item8',
                ),
                PopupMenuItem(
                  child: Text('Out of Work List'),
                  value: 'item9',
                ),
                PopupMenuItem(
                  child: Text('Apprentice Hours'),
                  value: 'item10',
                ),
                PopupMenuItem(
                  child: Text('Settings'),
                  value: 'item11',
                ),
                PopupMenuItem(
                  child: Text('Log Out'),
                  value: 'main',
                ),
              ];
            },
            onSelected: (value) {
              switch (value) {
                case 'log':
                  Navigator.pushNamed(context, '/log'); // Navigate to the about us page
                  break;
                case 'message':
                  Navigator.pushNamed(context, '/message'); // Navigate to the about us page
                  break;
                case 'abc':
                  Navigator.pushNamed(context, '/abc'); // Navigate to the about us page
                  break;
                case 'membershipcard':
                  Navigator.pushNamed(context, '/membershipcard'); // Navigate to the about us page
                  break;
                case 'qrcode':
                  Navigator.pushNamed(context, '/qrcode'); // Navigate to the about us page
                  break;
                case 'userprofile':
                  Navigator.pushNamed(context, '/userprofile'); // Navigate to the about us page
                  break;
                case 'home':
                  Navigator.pushNamed(context, '/'); // Navigate to the about us page
                  break;
              }
            },
          ),
        ],
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  backgroundColor: Colors.transparent, // Make the background transparent
                  contentPadding: EdgeInsets.zero, // Remove default padding
                  content: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Black background
                      Container(
                        color: Colors.white, // Adjust opacity as needed
                      ),
                      // Popup dialog
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 40), // Adjust margin as needed
                        decoration: BoxDecoration(
                          color: Color.fromARGB(255, 241, 241, 231).withOpacity(0.5), // White background
                          borderRadius: BorderRadius.circular(10), // Optional: Add border radius
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                'Digital Membership Card', // Popup title
                                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                              'ULW OPS:', // New heading
                              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                            ),
                            ),
                            SizedBox(height: 20), // Add more spacing
                            // Your ID card design here
                            Image.asset(
                              'assets/images/profile.jpg', // Path to your ID card image asset
                              width: 80, // Adjust width as needed
                            ),
                            SizedBox(height: 16), // Add some spacing
                            Text(
                              'John, Doe', // User name
                              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  '1234567', // User ID
                                  style: TextStyle(fontSize: 16),
                                ),
                                SizedBox(width: 20), // Add spacing between text columns
                                Text(
                                  '999', // Additional information
                                  style: TextStyle(fontSize: 16),
                                ),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Member #', // User ID
                                  style: TextStyle(fontSize: 11),
                                ),
                                SizedBox(width: 20), // Add spacing between text columns
                                Text(
                                  'local', // Additional information
                                  style: TextStyle(fontSize: 11),
                                ),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  '01/01/2019', // User ID
                                  style: TextStyle(fontSize: 16),
                                ),
                                SizedBox(width: 20), // Add spacing between text columns
                                Text(
                                  '01/01/2019', // Additional information
                                  style: TextStyle(fontSize: 16),
                                ),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Initiation', // User ID
                                  style: TextStyle(fontSize: 11),
                                ),
                                SizedBox(width: 20), // Add spacing between text columns
                                Text(
                                  'Paid Through', // Additional information
                                  style: TextStyle(fontSize: 11),
                                ),
                              ],
                              
                            ),
                            Align(
  alignment: Alignment.topRight, // Align to top right
  child: Padding(
    padding: const EdgeInsets.all(8.0),
    child: IconButton(
      icon: Icon(Icons.close), // Close icon
      onPressed: () {
        Navigator.of(context).pop(); // Close the dialog
      },
    ),
  ),
),

                          ],
                          
                        ),
                      ),
                    ],
                    
                  ),
                  
                );

              },
            );
          },
          child: Text('Show Membership Card Popup'), // Button to show the popup
        ),
      ),
    );
  }
}