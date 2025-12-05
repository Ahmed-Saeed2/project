import 'package:flutter/material.dart';


class About extends StatefulWidget {
  const About({super.key});

  @override
  State<About> createState() => _AboutState();
}

class _AboutState extends State<About> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Center(
            child: Column(
              children: [
                Divider(),
                SizedBox(height: 15,),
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
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                            '   This company has been established in 1880 by\n his majesty,\n'),
                        Text(
                            ' since that time the company is growing at stable\n rate..\n'),
                        Text(
                            ' For more information you may need to return to \n the right history..')
                      ],
                    ),
                  ),
                ),
                Divider(),
                SizedBox(height: 15,),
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
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                            'For more information contact us:\n'),
                        Text(
                            'tel: 7792884559\n fax: 552091897\n email: james.iredell@examplepetstore.com\n'),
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
      ),
    );
  }
}
