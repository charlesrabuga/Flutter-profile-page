import 'package:flutter/material.dart';

void main() {
    runApp(MyApp());
}

class MyApp extends StatelessWidget {
    @override
    Widget build(BuildContext context) {
        return MaterialApp(
            title: 'My Profile App',
            theme: ThemeData(
                primarySwatch: Colors.blue,
            ),
            home: ProfilePage(),
        );
    }
}

class ProfilePage extends StatefulWidget {
    @override
    _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
    @override
    Widget build(BuildContext context) {
        return Scaffold(
            backgroundColor: Colors.grey[100],
            appBar: AppBar(
                title: Text('Profile'),
                centerTitle: true,
                backgroundColor: Colors.blue,
                elevation: 0,
            ),
            body: Center(
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                        // Profile Pic
                        Container(
                            width: 160,
                            height: 160,
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                    color: Colors.blue,
                                    width: 4,
                                ),
                                boxShadow: [
                                    BoxShadow(
                                        color: Colors.black26,
                                        blurRadius: 10,
                                        offset: Offset(0, 5),
                                    ),
                                ],
                            ),
                            child: ClipOval(
                                child: Image.asset(
                                    'asset/image/harry-potter.jpg', // Placeholder image URL
                                    width: 160,
                                    height: 160,
                                    fit: BoxFit.cover,
                                ),
                            ),
                        ),
                        // Name
                        SizedBox(height: 20),
                        Text(
                            'GRC',
                            style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                            ),
                        ),
                        // Job Title
                        SizedBox(height: 8),
                        Text(
                            'College of Computer Studies', // Fixed typo here
                            style: TextStyle(
                                fontSize: 20,
                                color: Colors.blue,
                                fontWeight: FontWeight.w500,
                            ),
                        ),

                        //about me
                        SizedBox(height: 30),
                        Container(
                            padding: EdgeInsets.all(20),
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(15),
                                boxShadow: [
                                    BoxShadow(
                                        color: Colors.black12,
                                        blurRadius: 8,
                                        offset: Offset(0, 3)
                                    ),
                                ],
                            ),
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                    Text(
                                        'Program Description',
                                        style: TextStyle(
                                            fontSize: 20,
                                            color: Colors.blue,
                                            fontWeight: FontWeight.bold,
                                        ),
                                    ),
                                    SizedBox(height: 20),
                                    Text(
                                        'The BS Information Technology program includes the study of the utilization of both hardware and software technology',
                                        style: TextStyle(
                                            fontSize: 16,
                                            color: Colors.grey[700],
                                            height: 1.5,
                                        ),
                                        textAlign: TextAlign.left,
                                    )
                                ],
                            ),
                        )
                    ],
                ),
            ),
        );
    }
}