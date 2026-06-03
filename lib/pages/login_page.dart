import 'package:flutter/material.dart';
import 'home_page.dart';
import 'register_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  String namaUser = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffFFF7F8), 

      body: Stack(
        children: [

          // bulat kanan atas
          Positioned(
            top: -100,
            right: -100,
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                color: Colors.red.withValues(alpha: .12),
                shape: BoxShape.circle,
              ),
            ),
          ),

          // bulat kiri bawah
          Positioned(
            bottom: -80,
            left: -80,
            child: Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                color: Colors.red.withValues(alpha: .08),
                shape: BoxShape.circle,
              ),
            ),
          ),

          // titik kiri
          Positioned(
            top: 70,
            left: 20,
            child: dots(),
          ),

          // titik kanan
          Positioned(
            top: 130,
            right: 20,
            child: dots(),
          ),

          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(25),

                child: Container(
                  padding: EdgeInsets.all(25),

                  decoration: BoxDecoration(
                    color: Colors.white,

                    borderRadius:
                        BorderRadius.circular(35),

                    boxShadow: [

                      BoxShadow(
                        color:
                            Colors.black12,

                        blurRadius: 30,

                        offset:
                            Offset(0,10),
                      )

                    ],
                  ),

                  child: Column(
                    children: [

                      // logo
                      Container(
                        padding:
                            EdgeInsets.all(18),

                        decoration:
                            BoxDecoration(

                          shape:
                              BoxShape.circle,

                          color:
                              Colors.red
                                  .withValues(alpha: .08),

                          boxShadow: [

                            BoxShadow(
                              color: Colors.red
                                  .withValues(alpha: .2),

                              blurRadius: 20,
                            )

                          ],
                        ),

                        child:
                            Image.asset(
                          "assets/images/logo.png",
                          height: 90,
                        ),
                      ),

                      SizedBox(height: 20),

                      Text(
                        "Masuk",
                        style: TextStyle(
                          fontSize: 35,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 5),

                      Text(
                        "Selamat datang kembali!",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 15,
                        ),
                      ),

                      SizedBox(height: 30),

                      customField(
                        controller:
                            emailController,
                        hint:
                            "Masukkan Email",
                        icon:
                            Icons.email_outlined,
                      ),

                      SizedBox(height:15),

                      customField(
                        controller:
                            passwordController,
                        hint:
                            "Masukkan password",
                        icon:
                            Icons.lock_outline,
                        hide:true,
                      ),

                      SizedBox(height:10),

                      Align(
                        alignment:
                            Alignment.centerRight,

                        child: Text(
                          "Lupa Password?",
                          style: TextStyle(
                            color: Colors.red,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),
                      ),

                      SizedBox(height:30),

                      SizedBox(
                        width:
                            double.infinity,
                        height:55,

                        child:
                            ElevatedButton(

                          onPressed:(){

                            Navigator.push(
                              context,  
                              MaterialPageRoute(
                                builder: (_) => HomePage(
                                  nama: namaUser,
                                  email: emailController.text,
                                )
                              ),
                            );

                          },

                          style:
                              ElevatedButton.styleFrom(
                            elevation:10,
                            padding: EdgeInsets.zero,

                            shape:
                                RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(
                                      30),
                            ),
                          ),

                          child: Ink(
                            decoration:
                                BoxDecoration(
                              gradient:
                                  LinearGradient(
                                colors: [

                                  Color(
                                      0xffFF3D5A),

                                  Color(
                                      0xffC70039)

                                ],
                              ),

                              borderRadius:
                                  BorderRadius.circular(
                                      30),
                            ),

                            child: Container(
                              alignment:
                                  Alignment.center,

                              child: Text(
                                "Masuk",
                                style:
                                    TextStyle(
                                  color:
                                      Colors.white,

                                  fontSize:
                                      20,

                                  fontWeight:
                                      FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height:30),

                      Row(
                        children: [

                          Expanded(
                            child:
                                Divider(),
                          ),

                          Padding(
                            padding:
                                EdgeInsets.symmetric(
                                    horizontal:
                                        10),

                            child:
                                Text(
                              "atau masuk dengan",
                            ),
                          ),

                          Expanded(
                            child:
                                Divider(),
                          )

                        ],
                      ),

                      SizedBox(height:25),

                      // Google button

                      OutlinedButton(
                        onPressed:(){},

                        style:
                            OutlinedButton.styleFrom(

                          minimumSize:
                              Size(
                                  double.infinity,
                                  55),

                          shape:
                              RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(
                                    30),
                          ),
                        ),

                        child: Row(
                          mainAxisAlignment:
                              MainAxisAlignment.center,

                          children: [

                            CircleAvatar(
                              radius:15,
                              backgroundColor:
                                  Colors.white,

                              child: Text(
                                "G",
                                style: TextStyle(
                                  color:
                                      Colors.red,

                                  fontWeight:
                                      FontWeight.bold,

                                  fontSize:20,
                                ),
                              ),
                            ),

                            SizedBox(width:10),

                            Text(
                              "Login dengan Google",
                              style: TextStyle(
                                color: Colors.black,
                              ),
                            )

                          ],
                        ),
                      ),

                      SizedBox(height:25),

                      GestureDetector(
                        onTap: () async {

                          final data = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => RegisterPage(),
                            ),
                          );

                          if (data != null) {
                            setState(() {
                              emailController.text = data["email"];
                              namaUser = data["nama"];
                            });
                          }
                        },
                      

                        child: RichText(
                          text: TextSpan(
                            text:
                                "Belum punya akun? ",

                            style:
                                TextStyle(
                              color:
                                  Colors.black,
                            ),

                            children:[

                              TextSpan(
                                text:"Daftar",

                                style:
                                    TextStyle(
                                  color:
                                      Colors.red,

                                  fontWeight:
                                      FontWeight.bold,
                                ),
                              )

                            ],
                          ),
                        ),
                      ),

                    ],
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget customField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool hide=false,
  }) {

    return Container(
      decoration: BoxDecoration(
        boxShadow: [

          BoxShadow(
            color:
                Colors.black12,

            blurRadius:10,

            offset:
                Offset(0,4),
          )

        ],
      ),

      child: TextField(
        controller: controller,
        obscureText: hide,

        decoration: InputDecoration(
          hintText: hint,

          prefixIcon:
              Icon(icon),

          suffixIcon:
              hide
                  ? Icon(Icons.visibility_off_outlined)
                  : null,

          filled:true,
          fillColor: Colors.white,

          border:
              OutlineInputBorder(
            borderRadius:
                BorderRadius.circular(15),

            borderSide:
                BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget dots() {
    return Column(
      children: List.generate(
        4,
        (i)=>Row(
          children: List.generate(
            3,
            (j)=>Padding(
              padding:
                  EdgeInsets.all(4),

              child: Container(
                width:5,
                height:5,

                decoration:
                    BoxDecoration(
                  color:
                      Colors.red
                          .withValues(alpha: .4),

                  shape:
                      BoxShape.circle,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}