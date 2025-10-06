import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:unityapps_test_task/bloc/generate_bloc.dart';
import 'result_screen.dart';

class PromptScreen extends StatefulWidget {
  const PromptScreen({super.key});

  @override
  State<PromptScreen> createState() => _PromptScreenState();
}

class _PromptScreenState extends State<PromptScreen> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    final prompt = context.read<GenerateBloc>().state.prompt;
    _controller = TextEditingController(text: prompt);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onGenerate() {
    final trimmed = _controller.text.trim();
    context.read<GenerateBloc>().add(PromptChanged(trimmed));
    Navigator.of(context).push(CupertinoPageRoute(builder: (_) => const ResultScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<GenerateBloc, GenerateState>(
      listener: (context, state) {
        if (state.prompt != _controller.text) {
          _controller.text = state.prompt;
          _controller.selection = TextSelection.fromPosition(TextPosition(offset: _controller.text.length));
        }
      },
      child: CupertinoPageScaffold(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 20),
                  CupertinoTextField(
                    controller: _controller,
                    onChanged: (v) => context.read<GenerateBloc>().add(PromptChanged(v)),
                    placeholder: 'Describe what you want to see…',
                    placeholderStyle: TextStyle(color: CupertinoColors.systemGrey),
                    textAlignVertical: TextAlignVertical.top,
                    textInputAction: TextInputAction.newline,
                    minLines: 1,
                    maxLines: 5,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: CupertinoColors.systemGrey6,
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  const SizedBox(height: 20),
                  BlocBuilder<GenerateBloc, GenerateState>(
                    builder: (context, state) {
                      final isEmpty = state.prompt.trim().isEmpty;
                      return SizedBox(
                        width: double.infinity,
                        child: CupertinoButton(
                          borderRadius: BorderRadius.circular(12),
                          color:  CupertinoColors.activeBlue,
                          onPressed: isEmpty ?  null : _onGenerate,
                          child: Text(
                            'Generate',
                            style: TextStyle(
                              color: isEmpty ? CupertinoColors.inactiveGray : CupertinoColors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
