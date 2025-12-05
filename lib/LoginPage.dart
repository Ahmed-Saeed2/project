import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';


class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _controller = TextEditingController();


  final _formkey = GlobalKey<FormState>();

  Future<void> _saveData () async {

    final pref = await SharedPreferences.getInstance();
    pref.setString('Password', _controller.text);
    setState(() {
      _controller.clear();
    });

  }

  Future<void> _getData() async {
    final prfe = await SharedPreferences.getInstance();
    final data = prfe.getString('Password');
    if (data != null) {
      _controller.text = data;
    }

  }

  @override
  void initState() {
    _getData();
    super.initState();
  }





  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Padding(
          padding: const EdgeInsets.all(16.0),

          child: Form(
            key: _formkey,
            child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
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
                      child: Image.asset('images/lenovo2.jpg',width: 300, height: 300,),
                    ),
                  ),

                  SizedBox(height: 15,),
                  Divider(),

                  TextFormField(
                    controller: _controller,
                    obscureText: true,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Enter Password',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your password';
                      }
                      else if (value.length<8) {
                        return ' password should be at least 8 chars';
                      }else if (!RegExp("[a-z]").hasMatch(value)) {
                        return ' password should at least one lowercase chars';
                      }else if (!RegExp("[A-Z]").hasMatch(value)) {
                        return ' password should at least one uppercase chars';
                      }else if (!RegExp("[!#\$%&'*+-/=?^_`{|}~@]").hasMatch(value)) {
                        return ' password should at least one symbol';
                      }else if (!RegExp("[0-9]").hasMatch(value)) {
                        return ' password should at least one number';
                      }
                      return null;
                    },

                  ),

                  SizedBox(height: 20,),
                  ElevatedButton(
                    onPressed: () {
                      if (_formkey.currentState!.validate()) {
                        if(_controller.text=='yousef123&CS') {
                          _saveData();
                          Navigator.pushNamed(context,
                              '/EmployeePage'
                          );
                        }
                        else if(_controller.text=='ahmed123&CS')
                        {
                          _saveData();
                          Navigator.pushNamed(context,
                              '/employeePage2'
                          );
                        }
                        else {
                          showDialog(
                            context: context,
                            builder: (context) {
                              return AlertDialog(
                                content: Text('Wrong Password!: ${_controller.text}'),
                              );
                            },
                          );
                        }
                      }

                    },
                    child: Text('Log in'),
                  ),


                  SizedBox(height: 15,),
                  Divider(),


                ]

            ),
          ),

        ),
      ),
    );

  }
}
