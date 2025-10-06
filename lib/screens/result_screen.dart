import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:unityapps_test_task/bloc/generate_bloc.dart';

class ResultScreen extends StatefulWidget {
  const ResultScreen({super.key});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    context.read<GenerateBloc>().add(StartGeneration());
    _animController = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
    _fadeAnim = CurvedAnimation(parent: _animController, curve: Curves.easeIn);
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  void _animate() {
    _animController.reset();
    _animController.forward();
  }

  @override
  Widget build(BuildContext context) {
    final theme = CupertinoTheme.of(context);
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text('Result')),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: BlocConsumer<GenerateBloc, GenerateState>(
            listener: (context, state) {
              if (state.status == GenerateStatus.success) {
                _animate();
              }
            },
            builder: (context, state) {
              return Column(
                children: [
                  Expanded(
                    child: Center(
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 300),
                        child: _buildContentForState(state, theme),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: CupertinoButton(
                          borderRadius: BorderRadius.circular(12),
                          color: CupertinoColors.activeBlue,
                          onPressed:
                              state.status == GenerateStatus.loading
                                  ? null
                                  : () => context.read<GenerateBloc>().add(RetryGeneration()),
                          child: Text(
                            'Try another',
                            style: TextStyle(
                              color:
                                  state.status == GenerateStatus.loading
                                      ? CupertinoColors.inactiveGray
                                      : CupertinoColors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: CupertinoButton(
                          borderRadius: BorderRadius.circular(12),
                          color: CupertinoColors.systemGrey6,
                          onPressed: () {
                            context.read<GenerateBloc>().add(ResetToPrompt());
                            Navigator.of(context).pop();
                          },
                          child: const Text('New prompt'),
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildContentForState(GenerateState state, CupertinoThemeData theme) {
    switch (state.status) {
      case GenerateStatus.loading:
        return Column(
          key: const ValueKey('loading'),
          mainAxisSize: MainAxisSize.min,
          children: const [CupertinoActivityIndicator(radius: 14), SizedBox(height: 12), Text('Generating…')],
        );

      case GenerateStatus.failure:
        return Column(
          key: const ValueKey('error'),
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(CupertinoIcons.exclamationmark_triangle, size: 56, color: CupertinoColors.systemRed),
            const SizedBox(height: 8),
            const Text('Something went wrong.'),
            const SizedBox(height: 8),
            Text(
              state.errorMessage ?? 'Unknown error',
              style: theme.textTheme.textStyle.copyWith(color: CupertinoColors.systemGrey, fontSize: 13),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            CupertinoButton(
              borderRadius: BorderRadius.circular(12),
              color: CupertinoColors.activeBlue,
              onPressed: () => context.read<GenerateBloc>().add(RetryGeneration()),
              child: const Text('Retry', style: TextStyle(color: CupertinoColors.white)),
            ),
          ],
        );

      case GenerateStatus.success:
        return FadeTransition(
          key: const ValueKey('image'),
          opacity: _fadeAnim,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(state.imagePath!, fit: BoxFit.contain, width: double.infinity),
          ),
        );

      case GenerateStatus.idle:
        return const Text('No generation started yet.');
    }
  }
}
