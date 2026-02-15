// // 1. very simple input example and manipulating the input programmatically.
// import 'package:flutter/material.dart';

// void main() {
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: SimpleInputExample(),
//     );
//   }
// } 



// class SimpleInputExample extends StatelessWidget {
//   final TextEditingController controller = TextEditingController();

//   void _printInput() {
//     print(controller.text);
//   }

//   void del(){
//     controller.clear();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Simple Input Example")),
//       body: Column(
//         children: [
//           TextField(controller: controller),
//           ElevatedButton(onPressed: _printInput, child: Text("Print")),
//           SizedBox(height: 10),
//           ElevatedButton(onPressed: del, child: Text("clear")),
//         ],
//       ),
//     );
//   }
// }










// // 1️⃣ Manual validation (from scratch)  - implement custom Formstate like the built one.
// import 'package:flutter/material.dart';

// void main() {
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: MyForm(),
//     );
//   }
// }


// class MyForm extends StatefulWidget {
//   @override
//   _MyFormState createState() => _MyFormState();
// }

// class _MyFormState extends State<MyForm> {
//   final username = TextEditingController();
//   final password = TextEditingController();
//   String? usernameError;
//   String? passwordError;

//   void _submit() {
//     setState(() {
//       usernameError = username.text.isEmpty ? "Required" : null;
//       passwordError = password.text.length < 6 ? "Too short" : null;
//     });

//     if (usernameError == null && passwordError == null) {
//       print("Form is valid: username=${username.text}");
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Padding(
//         padding: EdgeInsetsGeometry.all(20),
//         child: Column(
//           children: [
//             TextField(
//               controller: username,
//               decoration: InputDecoration(
//                 labelText: "Username",
//                 errorText: usernameError,
//               ),
//             ),
//             TextField(
//               controller: password,
//               decoration: InputDecoration(
//                 labelText: "Password",
//                 errorText: passwordError,
//               ),
//               obscureText: true,
//             ),
//             ElevatedButton(
//               onPressed: _submit,
//               child: Text("Submit"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }












// // 2️⃣ Built-in Form + FormState validation with a GlobalKey with statefullwidget  - automatic version of the above.

// import 'package:flutter/material.dart';

// void main() {
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: MyFormWithBuiltIn(),
//     );
//   }
// }




// class MyFormWithBuiltIn extends StatefulWidget {
//   @override
//   _MyFormWithBuiltInState createState() => _MyFormWithBuiltInState();
// }

// class _MyFormWithBuiltInState extends State<MyFormWithBuiltIn> {
//   // GlobalKey connects to FormState
//   final _formKey = GlobalKey<FormState>();

//   final username = TextEditingController();
//   final password = TextEditingController();

//   void _submit() {
//     if (_formKey.currentState!.validate()) {
//       // all validators returned null (means valid)
//       print("Form is valid: username=${username.text}");
//     } else {
//       print("Form is invalid");
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Form(
//       key: _formKey, // 🔑 this links Form -> FormState
//       child: Scaffold(
//         body: Column(
//           children: [
//             TextFormField(
//               controller: username,
//               decoration: InputDecoration(labelText: "Username"),
//               validator: (value) {
//                 if (value == null || value.isEmpty) {
//                   return "Required";
//                 }
//                 return null; // null = valid
//               },
//             ),
//             TextFormField(
//               controller: password,
//               decoration: InputDecoration(labelText: "Password"),
//               obscureText: true,
//               validator: (value) {
//                 if (value == null || value.length < 6) {
//                   return "Too short";
//                 }
//                 return null;
//               },
//             ),
//             ElevatedButton(
//               onPressed: _submit,
//               child: Text("Submit"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }









// // 2️⃣ Built-in Form + FormState validation with a GlobalKey with statlesswidget 

import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MyFormWithBuiltIn(),
    );
  }
}

// Stateless version
class MyFormWithBuiltIn extends StatelessWidget {
  // GlobalKey connects to FormState
  final _formKey = GlobalKey<FormState>();

  final username = TextEditingController();
  final password = TextEditingController();

  void _submit() {
    if (_formKey.currentState!.validate()) {
      // all validators returned null (means valid)
      print("Form is valid: username=${username.text}");
    } else {
    print("Form is invalid");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey, // 🔑 this links Form -> FormState
      child: Scaffold(
        body: Column(
          children: [
            TextFormField(
              controller: username,
              decoration: InputDecoration(labelText: "Username"),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Required";
                }
                return null; // null = valid
              },
            ),
            TextFormField(
              controller: password,
              decoration: InputDecoration(labelText: "Password"),
              obscureText: true,
              validator: (value) {
                if (value == null || value.length < 6) {
                  return "Too short";
                }
                return null;
              },
            ),
            ElevatedButton(
              onPressed: _submit,
              child: Text("Submit"),
            ),
          ],
        ),
      ),
    );
  }
}






































































































// // 2. 
// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: LoginScreen(),
//     );
//   }
// }

// class LoginScreen extends StatefulWidget {
//   @override
//   _LoginScreenState createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   final _formKey = GlobalKey<FormState>(); // To identify the form
//   final username = TextEditingController();
//   final password = TextEditingController();

//   void submitForm() {
//     if (_formKey.currentState!.validate()) {
//       // If validation passes
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Login Successful ✅")),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Login Form")),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Form(
//           key: _formKey, // attach form key
//           child: Column(
//             children: [
//               TextFormField(
//                 controller: username,
//                 decoration: InputDecoration(labelText: "Username"),
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return "Please enter username";
//                   }
//                   return null; // input is valid
//                 },
//               ),
//               SizedBox(height: 16),
//               TextFormField(
//                 controller: password,
//                 obscureText: true, // hides password
//                 decoration: InputDecoration(labelText: "Password"),
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return "Please enter password";
//                   } else if (value.length < 6) {
//                     return "Password must be at least 6 characters";
//                   }
//                   return null;
//                 },
//               ),
//               SizedBox(height: 24),
//               ElevatedButton(
//                 onPressed: submitForm,
//                 child: Text("Login"),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }


