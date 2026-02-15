// // // 1 using bloc

// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';


// // ======================= EVENTS =======================
// abstract class ToneEvent {}

// class ToneSelected extends ToneEvent {
//   final String tone;
//   ToneSelected(this.tone);
// }


// // ======================= STATE =======================
// class ToneState {
//   final String selectedTone;
//   const ToneState({required this.selectedTone});
// }


// // ======================= BLOC =======================
// class ToneBloc extends Bloc<ToneEvent, ToneState> {
//   ToneBloc() : super(const ToneState(selectedTone: "Formal")) {
//     on<ToneSelected>((event, emit) {
//       emit(ToneState(selectedTone: event.tone));
//     });
//   }
// }


// // ======================= APP ENTRY =======================
// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: BlocProvider(
//         create: (_) => ToneBloc(),
//         child: const ToneSelector(),
//       ),
//     );
//   }
// }


// // ======================= UI =======================
// class ToneSelector extends StatelessWidget {
//   const ToneSelector({super.key});

//   final tones = const ["Formal", "Polite", "Friendly"];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Select Tone (BLoC)")),
//       body: Center(
//         child: BlocBuilder<ToneBloc, ToneState>(
//           builder: (context, state) {
//             return Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: tones.map((tone) {
//                 final isSelected = state.selectedTone == tone;
//                 return Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 8),
//                   child: ElevatedButton(
//                     onPressed: () {
//                       context.read<ToneBloc>().add(ToneSelected(tone));
//                       debugPrint("User selected tone: $tone");
//                     },
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor:
//                           isSelected ? Colors.blue : Colors.grey[300],
//                       foregroundColor:
//                           isSelected ? Colors.white : Colors.black,
//                     ),
//                     child: Text(
//                       tone,
//                       style: TextStyle(
//                         fontWeight:
//                             isSelected ? FontWeight.bold : FontWeight.normal,
//                       ),
//                     ),
//                   ),
//                 );
//               }).toList(),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }









// // 2.using state

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ToneSelector(),
    );
  }
}



class ToneSelector extends StatefulWidget {
  const ToneSelector({super.key});

  @override
  State<ToneSelector> createState() => _ToneSelectorState();
}



class _ToneSelectorState extends State<ToneSelector> {
  String selectedTone = "Formal";

  final tones = const ["Formal", "Polite", "Friendly"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Select Tone (Stateful)")),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: tones.map((tone) {
            final isSelected = selectedTone == tone;
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    selectedTone = tone;
                  });
                  debugPrint("User selected tone: $tone");
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: isSelected ? Colors.blue : Colors.grey[300],
                  foregroundColor: isSelected ? Colors.white : Colors.black,
                ),
                child: Text(
                  tone,
                  style: TextStyle(
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
