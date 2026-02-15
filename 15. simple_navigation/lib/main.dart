// // 1. with defining route for each screen

// import 'package:flutter/material.dart';

// void main() {
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: "Navigation Practice",
//       initialRoute: '/',
//       routes: {
//         '/': (context) => HomeScreen(),
//         '/writer': (context) => WriterScreen(),
//         '/interview': (context) => InterviewScreen(),
//       },
//     );
//   }
// }




// class HomeScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Home")),
//       body: Center(
//         child: ElevatedButton(
//           onPressed: () {
//             Navigator.pushNamed(context, '/writer');
//           },
//           child: Text("Go to Writer"),
//         ),
//       ),
//     );
//   }
// }


// class WriterScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Writer")),
//       body: Center(
//         child: ElevatedButton(
//           onPressed: () {
//             Navigator.pushNamed(context, '/interview');
//           },
//           child: Text("Go to Interview"),
//         ),
//       ),
//     );
//   }
// }


// class InterviewScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Interview")),
//       body: Center(
//         child: ElevatedButton(
//           onPressed: () {
//             Navigator.pop(context);        // Go back to Writer
//           },
//           child: Text("⬅ Back"),
//         ),
//       ),
//     );
//   }
// }









// 2. without defining route
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Navigation Practice",
      home: HomeScreen(),                // initial screen directly
    );
  }
}

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home")),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => WriterScreen()),
            );
          },
          child: const Text("Go to Writer"),
        ),
      ),
    );
  }
}

class WriterScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Writer")),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => InterviewScreen()),
            );
          },
          child: const Text("Go to Interview"),
        ),
      ),
    );
  }
}

class InterviewScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Interview")),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.pop(context); // go back
          },
          child: const Text("⬅ Back"),
        ),
      ),
    );
  }
}
