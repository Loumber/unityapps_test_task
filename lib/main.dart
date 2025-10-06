import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:unityapps_test_task/bloc/generate_bloc.dart';
import 'screens/prompt_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GenerateBloc(),
      child: const CupertinoApp(
        debugShowCheckedModeBanner: false,
        title: 'Prompt Generator',
        theme: CupertinoThemeData(
          brightness: Brightness.light,
          primaryColor: CupertinoColors.activeBlue,
          scaffoldBackgroundColor: CupertinoColors.lightBackgroundGray,
        ),
        home: PromptScreen(),
      ),
    );
  }
}
