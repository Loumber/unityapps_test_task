part of 'generate_bloc.dart';

abstract class GenerateEvent {}

class PromptChanged extends GenerateEvent {
  final String prompt;
  PromptChanged(this.prompt);
}

class StartGeneration extends GenerateEvent {}

class RetryGeneration extends GenerateEvent {}

class ResetToPrompt extends GenerateEvent {}
