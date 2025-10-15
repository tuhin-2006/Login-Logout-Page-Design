import 'package:flutter/material.dart';

class MyLogin extends StatefulWidget {
  const MyLogin({super.key});

  @override
  State<MyLogin> createState() => _MyLoginState();
}

class _MyLoginState extends State<MyLogin> {
  @override
  Widget build(BuildContext context) {
    return Container(
      //Background image set.
      decoration: BoxDecoration(
          image: DecorationImage(
              image: AssetImage('assets/login.png'), fit: BoxFit.cover)),
      //Foreground Style.
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Stack(
          children: [
            //Sign in message.
            Container(
              padding: EdgeInsets.only(left: 35, top: 130),
              child: Text(
                "Welcome\nBack",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 33,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            SingleChildScrollView(
              child: Container(
                padding: EdgeInsets.only(
                    top: MediaQuery.of(context).size.height * 0.44,
                    right: 35,
                    left: 35),
                child: Column(
                  children: [
                    //E-mail Text Field.
                    TextField(
                      decoration: InputDecoration(
                          fillColor: Colors.grey.shade200,
                          filled: true,
                          hintText: 'E-mail',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          )),
                    ),

                    SizedBox(
                      height: 25,
                    ),
                    //Password Text Field.
                    TextField(
                      decoration: InputDecoration(
                          fillColor: Colors.grey.shade200,
                          filled: true,
                          hintText: 'Password',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          )),
                      maxLength: 12,
                      obscureText: true, //Hide password
                    ),
                    SizedBox(
                      height: 15,
                    ),
                    Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(),
                          child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                  padding: EdgeInsets.only(left: 35, right: 35),
                                  minimumSize: Size(double.infinity, 40),
                                  backgroundColor: Colors.lightBlue,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(11)),
                                  )),
                              child: Text(
                                ' Login ',
                                style: TextStyle(fontSize: 20),
                              )),
                        )
                      ],
                    ),
                    //Sign In Option Create.
                    // Row(
                    //
                    //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //   children: [
                    //     Text(
                    //       'Sign In',
                    //       style: TextStyle(
                    //           color: Color(0xfff4c505b),
                    //           fontSize: 25,
                    //           fontWeight: FontWeight.w700),
                    //     ),
                    //     CircleAvatar(
                    //       radius: 30,
                    //       backgroundColor: Color(0xfff4c505b),
                    //       child: IconButton(
                    //         color: Colors.white,
                    //         onPressed: () {},
                    //         icon: Icon(Icons.arrow_forward),
                    //       ),
                    //     )
                    //   ],
                    // ),
                    SizedBox(
                      height: 0,
                    ),
                    //Sigh Up & Forget Password option Create.
                    Column(
                      children: [
                        TextButton(
                            onPressed: () {},
                            child: Text(
                              'Forget Password',
                              style: TextStyle(
                                decoration: TextDecoration.underline,
                                fontSize: 13,
                                color: Color(0xfff4c505b),
                              ),
                            )),
                        SizedBox(
                          height: 30,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text('Don\'t have an account?'),
                            TextButton(
                                onPressed: () {
                                  Navigator.pushNamed(context, 'register');
                                },

                                child: Text(
                                  'Sign Up',
                                  style: TextStyle(
                                    decoration: TextDecoration.underline,
                                    fontSize: 15,
                                    color: Color(0xfff4c505b),
                                  ),
                                )),
                          ],
                        ),
                      ],
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
