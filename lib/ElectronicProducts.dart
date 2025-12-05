import 'package:flutter/material.dart';


class ElectronicProducts extends StatefulWidget {
  const ElectronicProducts({super.key});

  @override
  State<ElectronicProducts> createState() => _ElectronicProductsState();
}

class _ElectronicProductsState extends State<ElectronicProducts> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          Divider(),
          SizedBox(height: 15,),
          ListTile(
            leading: Icon(Icons.computer,size: 50,color: Colors.blue,),
            title: Text('Computers',style: TextStyle(color: Colors.deepOrange),),
            subtitle: Text('click to see'),
            onTap: (){
              Navigator.push(context,
                MaterialPageRoute(builder: (context)
                {
                  return Scaffold(
                    appBar: AppBar(
                      centerTitle: true,
                      title: Text('Computers Page',style: TextStyle(fontSize: 16,color: Colors.pinkAccent),),

                    ),
                    body: SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(height: 10,),
                          Divider(),
                          Container(
                            width: 400,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: Colors.lime,
                              shape: BoxShape.rectangle,
                              border: Border.all(
                                color: Colors.pink,
                                width: 2,
                                style: BorderStyle.solid,
                              ),
                            ),
                            child: Center(
                              child: Column(
                                children: [
                                  Image.asset('images/lenovo1.jpg',width: 100,height: 100,),
                                  Text('Lenovo L660, the super computer you ever seen,\n'),
                                  Text(' with 24mpx front camera,and 14 inch flex screen,\n and more,\n'),
                                  Text('for more information see the catalog..')
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 15,),
                          Divider(),
                          Container(
                            width: 400,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: Colors.orangeAccent,
                              shape: BoxShape.rectangle,
                              border: Border.all(
                                color: Colors.pink,
                                width: 2,
                                style: BorderStyle.solid,
                              ),
                            ),
                            child: Center(
                              child: Column(
                                children: [
                                  Image.asset('images/lenovo2.jpg',width: 100,height: 100,),
                                  Text('Lenovo T990, the super computer you ever seen,\n'),
                                  Text(' with 25mpx front camera,and 14inch 360 flex screen,\n and more,\n'),
                                  Text('for more information see the catalog..')
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 15,),
                          Divider(),
                        ],
                      ),
                    ),
                  );
                }
                ),
              );
            },
          ),
          Divider(),
          ListTile(
              leading: Icon(Icons.keyboard,size: 50,color: Colors.deepOrange,),
              title: Text('Computer Accessories',style: TextStyle(color: Colors.pinkAccent),),
              subtitle: Text('click to see'),
              onTap: () {
                Navigator.push(context,
                  MaterialPageRoute(builder: (context) {
                    return Scaffold(
                      appBar: AppBar(
                        centerTitle: true,
                        title: Text('Computer Accessories Page', style: TextStyle(
                            fontSize: 16, color: Colors.pinkAccent),),

                      ),
                      body: SingleChildScrollView(
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(height: 10,),
                              Divider(),
                              Container(
                                width: 400,
                                margin: EdgeInsets.all(9.0),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: Colors.black12,
                                  shape: BoxShape.rectangle,
                                  border: Border.all(
                                    color: Colors.pink,
                                    width: 2,
                                    style: BorderStyle.solid,
                                  ),
                                ),
                                child: Center(
                                  child: Column(
                                    children: [
                                      Image.asset('images/wireless keyboard.jpg',width: 150,height: 150,),
                                      Text(
                                          'Wireless keyboard, the super keyboard you ever seen,\n'),
                                      Text(
                                          'with lightened buttons, and more,\n'),
                                      Text(
                                          'for more information see the catalog..')
                                    ],
                                  ),
                                ),
                              ),

                              SizedBox(height: 15,),
                              Divider(),
                              Container(
                                width: 400,
                                margin: EdgeInsets.all(9.0),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: Colors.black26,
                                  shape: BoxShape.rectangle,
                                  border: Border.all(
                                    color: Colors.pink,
                                    width: 2,
                                    style: BorderStyle.solid,
                                  ),
                                ),
                                child: Center(
                                  child: Column(
                                    children: [
                                      Image.asset('images/mouse.jpg',width: 100,height: 100,),
                                      Text('Wireless Mouse, the super mouse you ever seen,\n'),
                                      Text('with amazing colors, and more,\n'),
                                      Text('for more information see the catalog..')
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(height: 15,),
                              Divider(),
                            ]
                        ),
                      ),

                    );
                  }
                  ),
                );
              }
          ),
          Divider(),
          SizedBox(height: 15,),
          Image.asset('images/wireless keyboard.jpg',width: 200,height: 200,),
          SizedBox(height: 15,),
          Divider(),

        ],
      ),


    );
  }
}
