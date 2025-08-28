import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  bool _isMenuOpen = false;
  void _toggleMenu() {
    setState(() {
      _isMenuOpen = !_isMenuOpen;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Contenu principal glissant
          AnimatedContainer(
            duration: Duration(milliseconds: 300),
            transform: Matrix4.translationValues(_isMenuOpen ? 250 : 0, 0, 0),
            child: GestureDetector(
              onTap: () {
                if (_isMenuOpen) _toggleMenu();
              },
              child: Column(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(
                                top: 35, bottom: 20
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  child: IconButton(
                                    icon: Icon(Icons.menu, color: Colors.blueAccent, size: 30,),
                                    onPressed: Scaffold.of(context).openDrawer,
                                  ),
                                ),
                                Container(
                                  child: Text("Aceuille",style: TextStyle(fontSize: 20),),
                                ),
                                Container(
                                  child: IconButton(
                                    onPressed: (){},
                                    icon:  Icon(Icons.notifications_none, color: Colors.blueAccent, size: 30),
                                  ),
                                )
                              ],
                            ),
                          ),
                            Container(
                              padding: EdgeInsets.only(bottom: 10),
                              child: Text(
                                "Lorem ipsum dolor, sit amet consectetur adipisicing elit. Reprehenderit, illo temporibus.",
                                style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),


        ],
      ),
      // Barre de navigation fixe
    );
  }
}
