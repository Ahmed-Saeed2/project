import 'package:flutter/material.dart';
import 'LoginPage.dart';
import 'About.dart';
import 'MobileProducts.dart';
import 'ElectronicProducts.dart';


class IndexPage extends StatefulWidget {
  const IndexPage({super.key});

  @override
  State<IndexPage> createState() => _IndexPageState();
}

class _IndexPageState extends State<IndexPage> {
  int _bottombar = 0;

  List<Widget> _pages = [
    LoginPage(),
    About(),
    MobileProducts(),
    ElectronicProducts(),
  ];
  String _getting(int b ){
    switch(b){
      case 0:
        return 'LoginPage';
      case 1:
        return 'About';
      case 2:
        return 'Mobile Products';
      case 3:
        return 'Electronic Products';
      default:
        return 'Error';
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_getting(_bottombar)),
      ),
      body: IndexedStack(
        index: _bottombar,
        children:
        _pages,

      ),
      bottomNavigationBar: BottomNavigationBar(
          currentIndex: _bottombar,
          unselectedItemColor: Colors.grey[600],
          selectedItemColor: Colors.blue[800],

          onTap: (index){
            setState(() {
              _bottombar=index;
            });
          },

          items: [
            BottomNavigationBarItem(
              label: 'LoginPage',
              icon: Icon(Icons.login),
            ),

            BottomNavigationBarItem(
              label: 'About',
              icon: Icon(Icons.info_outline),
            ),

            BottomNavigationBarItem(
                label: 'MobileProducts',
                icon: Icon(Icons.mobile_friendly_sharp)
            ),

            BottomNavigationBarItem(
                label: 'ElectronicPages',
                icon: Icon(Icons.production_quantity_limits)
            ),

          ]
      ),
    );

  }
}
