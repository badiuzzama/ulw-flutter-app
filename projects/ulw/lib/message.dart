import 'package:flutter/material.dart';

class Message extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade900, // Dark blue background color
        //automaticallyImplyLeading: false, // Remove back button
        iconTheme: IconThemeData(color: Colors.white),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Message Center',
              style: TextStyle(
                color: Colors.white, // Set title text color to white
              ),
            ),
            SizedBox(width: 8), // Add spacing between title and message count
            Container(
              padding: EdgeInsets.symmetric(horizontal: 6, vertical: 4),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.red,
              ),
              child: Row(
                children: [
                  Text(
                    '5', // Your message count here
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12, // Set message count text color to white
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        // leading: Padding(
        //   padding: EdgeInsets.only(left: 12.0),
        //   child: GestureDetector(
        //     onTap: () {
              
        //     },
        //     child: CircleAvatar(
        //       backgroundImage: AssetImage('assets/images/hijabi.jpeg'), // Your profile image
        //       radius: 20.0,
        //     ),
        //   ),
        // ),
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
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: [
                ListTile(
                  leading: Icon(Icons.circle_sharp),
                  title: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Heading 1',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              'Paragraph 1: Your text here',
                              style: TextStyle(fontSize: 14),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        '10:00 AM',
                        style: TextStyle(
                          color: Colors.black54,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                Divider(),
                ListTile(
                  leading: Icon(Icons.circle_sharp),
                  title: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Heading 2',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              'Paragraph 2: Your text here',
                              style: TextStyle(fontSize: 14),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        '11:00 AM',
                        style: TextStyle(
                          color: Colors.black54,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                Divider(),
                ListTile(
                  leading: Icon(Icons.circle_sharp),
                  title: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Heading 3',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              'Paragraph 3: Your text here',
                              style: TextStyle(fontSize: 14),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        '12:00 PM',
                        style: TextStyle(
                          color: Colors.black54,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                Divider(),
                ListTile(
                  leading: Icon(Icons.circle_sharp),
                  title: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Heading 4',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              'Paragraph 4: Your text here',
                              style: TextStyle(fontSize: 14),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        '5:00 PM',
                        style: TextStyle(
                          color: Colors.black54,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                Divider(),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Text(
              'Members Only News',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ListTile(
            leading: Icon(Icons.circle_sharp),
            title: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Additional Heading',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'Additional Paragraph: Your text here',
                        style: TextStyle(fontSize: 14),
                      ),
                    ],
                  ),
                ),
                Text(
                  '2:00 PM',
                  style: TextStyle(
                    color: Colors.black54,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Divider(),
        ],
      ),
      bottomNavigationBar: Divider(),
    );
  }
}