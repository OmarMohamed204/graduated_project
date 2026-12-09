import 'package:flutter/material.dart';
import 'package:graduated_project/pages/homePages/about.dart';
import 'package:graduated_project/pages/homePages/contactUs.dart';
import 'package:graduated_project/pages/homePages/homepage.dart';
import 'package:graduated_project/pages/login.dart';
import 'package:graduated_project/pages/profile.dart';
import 'package:graduated_project/pages/homePages/settings.dart';

class CustomDrawer extends StatefulWidget {
  const new({super.key});

  @override
  State<CustomDrawer> createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      
            child: Column(
              children: [
                UserAccountsDrawerHeader(
                  // decoration: BoxDecoration(
                  //   image: DecorationImage(
                  //     image: AssetImage("assets/images/logo1.jpeg"),
                  //     fit: BoxFit.cover,
                  //   ),
                  // ),
                  accountName: Text(
                    "Omar",
                    style: TextStyle(color: Colors.black),
                  ),
                  accountEmail: Text(
                    "om3931930@gmail.com",
                    style: TextStyle(color: Colors.black),
                  ),

                  currentAccountPicture: CircleAvatar(
                    backgroundImage: AssetImage("assets/images/view.jpeg"),
                  ),
                  currentAccountPictureSize: Size.square(77),
                ),

                ListTile(
                  title: Text('Home'),
                  leading: Icon(Icons.home),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => HomePage()),
                    );
                  },
                ),

                ListTile(
                  title: Text('Profile'),
                  leading: Icon(Icons.person),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ProfilePage()),
                    );
                  },
                ),

                // ListTile(
                //   title: Text(l10n.darkMode),
                //   leading: Icon(Icons.dark_mode),
                //   trailing: Consumer<ThemeProvider>(
                //     builder: (context, val, child) {
                //       return Switch(
                //         activeThumbColor: Colors.green,
                //         activeTrackColor: Colors.black,
                //         inactiveThumbColor: Colors.red,
                //         inactiveTrackColor: Colors.white,
                //         value: val.isDark,
                //         onChanged: (value) {
                //           val.toggleTheme();
                //         },
                //       );
                //     },
                //   ),
                // ),

                ListTile(
                  title: Text('About'),
                  leading: Icon(Icons.help_center),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => AboutPage()),
                    );
                  },
                ),

                ListTile(
                  title: Text('Contact US'),
                  leading: Icon(Icons.phone),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ContactUs()),
                    );
                  },
                ),

                ListTile(
                  title: Text('Settings'),
                  leading: Icon(Icons.settings),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SettingsPage()),
                    );
                  },
                ),

                ListTile(
                  title: Text('Log out'),
                  leading: Icon(Icons.exit_to_app),
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text('j'),
                        content: Text('j'),

                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: Text('k'),
                          ),

                          TextButton(
                            onPressed: () async {
                              Navigator.pop(context);

                              // await FirebaseAuth.instance.signOut();

                              if (!context.mounted) return;

                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => LoginPage(),
                                ),
                              );
                            },
                            child: Text('k'),
                          ),
                        ],
                      ),
                    );
                  },
                ),

                Spacer(),

                Container(
                  padding: EdgeInsets.only(bottom: 14),
                  child: Text('j', style: TextStyle(fontSize: 16)),
                ),
              ],
            ),
          
    );
  }
}