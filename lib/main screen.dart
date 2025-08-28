import 'package:campus_apc_v1/cours%20page/cours_page.dart';
import 'package:campus_apc_v1/home%20page/home_page.dart';
import 'package:flutter/material.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  int _currentIndex = 0;
  bool _isDrawerOpen = false;

  final List<Widget> _pages = [
    HomePage(), 
    CoursPage()
    
    ];

  void _onTap(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  void _onDrawerChanged(bool isOpen) {
    setState(() {
      _isDrawerOpen = isOpen;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Colors.white,
      drawer: Drawer(
        backgroundColor: Colors.blueAccent,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DrawerHeader(
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    child: Container(
                      margin: EdgeInsets.only(
                        top: MediaQuery.of(context).padding.top,
                        left: 20,
                      ),
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        border: Border.all(width: 2.5, color: Colors.white),
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: Icon(
                        Icons.arrow_back_ios_new_outlined,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(width: 5),
                  Container(
                    margin: EdgeInsets.only(
                      top: MediaQuery.of(context).padding.top,
                      left: 20,
                      right: 20,
                    ),
                    child: Text(
                      "Mon Menu",
                      style: TextStyle(color: Colors.white, fontSize: 25),
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(25)),
                  color: Colors.white,
                ),
                padding: EdgeInsets.all(12),
                child: Icon(Icons.person_2, color: Colors.blueAccent),
              ),
              title: Text(
                "Profil",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
              onTap: () {},
            ),
            SizedBox(height: 10),
            ListTile(
              leading: Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(25)),
                  color: Colors.white,
                ),
                child: Icon(Icons.discount, color: Colors.blueAccent),
              ),
              title: Text(
                "promo",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
              onTap: () {},
            ),
            SizedBox(height: 10),
            ListTile(
              leading: Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(25)),
                  color: Colors.white,
                ),
                child: Icon(Icons.book, color: Colors.blueAccent),
              ),
              title: Text(
                "renue",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
              onTap: () {},
            ),
            SizedBox(height: 10),
            ListTile(
              leading: Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(25)),
                  color: Colors.white,
                ),
                child: Icon(Icons.receipt, color: Colors.blueAccent),
              ),
              title: Text(
                "reçu",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
              onTap: () {},
            ),
            SizedBox(height: 10),
            ListTile(
              leading: Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(25)),
                  color: Colors.white,
                ),
                child: Icon(Icons.place, color: Colors.blueAccent),
              ),
              title: Text(
                "libreri locale",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
              onTap: () {},
            ),
            SizedBox(height: 10),
            ListTile(
              leading: Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(25)),
                  color: Colors.white,
                ),
                child: Icon(
                  Icons.delivery_dining_rounded,
                  color: Colors.blueAccent,
                ),
              ),
              title: Text(
                "Livraison",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
              onTap: () {},
            ),
          ],
        ),
      ),
      onDrawerChanged: _onDrawerChanged,
      body: Stack(
        children: [
          _pages[_currentIndex],

          // ✅ Membrane blanche semi-transparente
          if (_isDrawerOpen) Container(color: Colors.white.withOpacity(0.15)),
        ],
      ),

      bottomNavigationBar: Container(
        margin: EdgeInsets.all(16),
        height: 70,
        decoration: BoxDecoration(
          color: Colors.blueAccent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(icon: Icons.home, index: 0),
            _buildNavItem(icon: Icons.favorite_border, index: 1),
            _buildNavItem(icon: Icons.notifications_none, index: 2),
            _buildNavItem(icon: Icons.person_outline, index: 3),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem({required IconData icon, required int index}) {
    bool isSelected = _currentIndex == index;
    return GestureDetector(
      onTap: () => _onTap(index),
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: isSelected
            ? BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              )
            : null,
        child: Icon(
          icon,
          color: isSelected ? Colors.blueAccent : Colors.white70,
        ),
      ),
    );
  }
}
