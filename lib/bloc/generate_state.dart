part of 'generate_bloc.dart';

enum GenerateStatus { idle, loading, success, failure }

class GenerateState extends Equatable {
  final String prompt;
  final GenerateStatus status;
  final String? imagePath;
  final String? errorMessage;

  const GenerateState({required this.prompt, required this.status, this.imagePath, this.errorMessage});

  factory GenerateState.initial() {
    return const GenerateState(prompt: '', status: GenerateStatus.idle);
  }

  GenerateState copyWith({String? prompt, GenerateStatus? status, String? imagePath, String? errorMessage}) {
    return GenerateState(
      prompt: prompt ?? this.prompt,
      status: status ?? this.status,
      imagePath: imagePath ?? this.imagePath,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [prompt, status, imagePath, errorMessage];
}
