
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _formKey = GlobalKey<FormState>(); // ⭐️ مهم جدًا

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        drawer: Drawer(),
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.blueAccent,
          title: Text("Login Screen"),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "Login",
                  style: TextStyle(
                    fontSize: 35,
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 25),

                Form(
                  key: _formKey, // ⭐️ لازم يتحدد هنا
                  child: Column(
                    children: [
                      // Username
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: "User Name",
                          hintText: "Enter your user name",
                          prefixIcon: Icon(Icons.person),
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          return value!.isEmpty
                              ? "Please enter username"
                              : null;
                        },
                      ),

                      SizedBox(height: 30),

                      // Email
                      TextFormField(
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          labelText: "Email",
                          hintText: "Enter your email",
                          prefixIcon: Icon(Icons.email),
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          return value!.isEmpty ? "Please enter email" : null;
                        },
                      ),

                      SizedBox(height: 30),

                      // Password
                      TextFormField(
                        keyboardType: TextInputType.visiblePassword,
                        obscureText: true,
                        decoration: InputDecoration(
                          labelText: "Password ",
                          hintText: "Enter your password",
                          prefixIcon: Icon(Icons.lock), // ⭐️ اتصلحت
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          return value!.isEmpty
                              ? "Please enter password"
                              : null;
                        },
                      ),


                      SizedBox(height: 30),
                      // Button
                      MaterialButton(
                        minWidth: double.infinity,
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            print("Login Success");
                          }
                        },
                        child: Text("Login"),
                        color: Colors.blue,
                        textColor: Colors.white,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}