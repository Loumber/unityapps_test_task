import 'dart:math';
import 'dart:async';


Future<String> generate(String prompt) async {
  final rnd = Random();
  final delayMs = 2000 + rnd.nextInt(1000);
  await Future.delayed(Duration(milliseconds: delayMs));


  final succeed = rnd.nextBool();
  if (!succeed) {
    throw Exception('Generation failed. Try again.');
  }


  return 'assets/placeholder.jpg';
}
