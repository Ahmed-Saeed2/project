import 'package:flutter/material.dart';


class MobileProducts extends StatefulWidget {
  const MobileProducts({super.key});

  @override
  State<MobileProducts> createState() => _MobileProductsState();
}

class _MobileProductsState extends State<MobileProducts> {
  String title1= 'Samsung Mobiles';
  String title2= 'Iphone Mobiles';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          Divider(),
          SizedBox(height: 15,),
          ListTile(
            leading: Icon(Icons.mobile_friendly,size: 50,color: Colors.blue,),
            title: Text(title1,style: TextStyle(color: Colors.orange),),
            subtitle: Text('click to see'),
            onTap: (){
              Navigator.push(context,
                MaterialPageRoute(builder: (context)
                {
                  return Scaffold(
                    appBar: AppBar(
                      centerTitle: true,
                      title: Text('Samsung Mobiles Page',style: TextStyle(fontSize: 16,color: Colors.pinkAccent),),

                    ),
                    body: SingleChildScrollView(
                      child:SingleChildScrollView(
                        scrollDirection: Axis.vertical,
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
                                    Image.asset('images/SG-20.jpg',width: 100,height: 100,),
                                    Text(' Samsung Galaxy 20 ultra, the super phone you ever seen,with 24mpx front camera,and more.\n'),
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
                                    Image.asset('images/SG-23.jpg',width: 100,height: 100,),
                                    Text(' Samsung Galaxy 23 ultra, the super phone you ever seen,with 25mpx front camera,and more.\n'),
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
                    ),
                  );
                }
                ),
              );
            },
          ),
          Divider(),
          ListTile(
              leading: Icon(Icons.mobile_friendly,size: 50,color: Colors.deepOrange,),
              title: Text(title2,style: TextStyle(color: Colors.pinkAccent),),
              subtitle: Text('click to see'),
              onTap: () {
                Navigator.push(context,
                  MaterialPageRoute(builder: (context)
                  {
                    return Scaffold(
                      appBar: AppBar(
                        centerTitle: true,
                        title: Text('Iphone Mobiles Page',style: TextStyle(fontSize: 16,color: Colors.pinkAccent),),

                      ),
                      body: SingleChildScrollView(
                        scrollDirection: Axis.vertical,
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
                                    Image.asset('images/iPhone-17.jpeg',width: 150,height: 150,),
                                    Text(' Iphone 17 pro, the super phone you ever seen,\n'),
                                    Text(' with 24mpx front camera,and more,\n'),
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
                                    Image.asset('images/iphone-17air.jpg',width: 150,height: 150,),
                                    Text(' Iphone 17 air, the super phone you ever seen,\n'),
                                    Text(' with 25mpx front camera,and very slim body,and more,\n'),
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
              }
          ),

          Divider(),
          SizedBox(height: 15,),
          Image.asset('images/iPhone-17.jpeg',width: 200,height: 200,),
          SizedBox(height: 15,),
          Divider(),

        ],
      ),



    );
  }
}
