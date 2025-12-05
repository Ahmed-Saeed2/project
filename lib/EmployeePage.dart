import 'package:flutter/material.dart';



class EmployeePage extends StatefulWidget {
  const EmployeePage({super.key});

  @override
  State<EmployeePage> createState() => _EmployeePageState();
}

class _EmployeePageState extends State<EmployeePage> {

  void _Navi (){
    Navigator.push(context,
      MaterialPageRoute(builder: (context)
      {
        return Scaffold(
          appBar: AppBar(
            centerTitle: true,
            title: Text('Documents',style: TextStyle(fontSize: 16,color: Colors.pinkAccent),),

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
                          Icon(Icons.warning_amber,size: 50,color: Colors.blue,),
                          Text(' This a secret file'),
                          Text('Only Authorized people can see it'),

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
                          Icon(Icons.warning_amber,size: 50,color: Colors.blue,),
                          Text(' This a secret file'),
                          Text('Only Authorized people can see it'),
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
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('Employee Page',style: TextStyle(color: Colors.deepOrange),),
          centerTitle: true,
        ),
        body:  SingleChildScrollView(
            child: Center(
              child: Column(
                children: [
                  SizedBox(height: 15,),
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
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircleAvatar(
                              radius: 50,
                              backgroundImage: Image.asset('images/water.jpg',width: 350, height: 250).image,
                            ),
                            Text('Employee name here',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
                            Text('Computer Science!'),
                            Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.email),
                                  Text('Email:',style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,
                                      color: Colors.redAccent),),
                                ]
                            ),
                            Text('employee@gmail.com',style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,
                                color: Colors.redAccent),),
                            Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.phone),
                                  Text('Phone:',style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,
                                      color: Colors.teal),),
                                ]
                            ),
                            Text('7777777777',style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,
                                color: Colors.teal),),
                          ]
                      ),
                    ),
                  ),
                  const SizedBox(height: 10,),
                  const Divider(),

                  Container(
                    width:400,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.limeAccent,
                      shape: BoxShape.rectangle,
                      border: Border.all(
                        color: Colors.black,
                        width: 2,
                        style: BorderStyle.solid,
                      ),

                    ),

                    child:
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,

                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('Information:',style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold,
                              color: Colors.purpleAccent,
                            ),)
                          ],
                        ),
                        Column(
                          children: [
                            Text('1-Data Analyist & Vice dean for Product Management'),
                            Text('2-Computer Scientist'),
                            Text('3-Five years experience in Product Management'),
                          ],
                        ),

                        const SizedBox(height: 5,),
                      ],
                    ),
                  ),
                  SizedBox(height: 15,),
                  Divider(),

                  ElevatedButton(
                      onPressed:(){
                        _Navi();
                      },
                      child: Text('Documents')
                  )
                ],
              ),
            )
        )

    );
  }
}
