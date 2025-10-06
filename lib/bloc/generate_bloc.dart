import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../mock_api.dart';

part 'generate_event.dart';
part 'generate_state.dart';

class GenerateBloc extends Bloc<GenerateEvent, GenerateState> {
  GenerateBloc() : super(GenerateState.initial()) {
    on<PromptChanged>((e, emit) {
      emit(state.copyWith(prompt: e.prompt));
    });

    on<StartGeneration>((e, emit) async {
      emit(state.copyWith(status: GenerateStatus.loading, errorMessage: null));
      try {
        final result = await generate(state.prompt);
        emit(state.copyWith(
          status: GenerateStatus.success,
          imagePath: result,
          errorMessage: null,
        ));
      } catch (err) {
        emit(state.copyWith(
            status: GenerateStatus.failure,
            errorMessage: err.toString(),
        ));
      }
    });

    on<RetryGeneration>((e, emit) async {
      emit(state.copyWith(status: GenerateStatus.loading, errorMessage: null));
      try {
        final result = await generate(state.prompt);
        emit(state.copyWith(
          status: GenerateStatus.success,
          imagePath: result,
          errorMessage: null,
        ));
      } catch (err) {
        emit(state.copyWith(
            status: GenerateStatus.failure,
            errorMessage: err.toString(),
        ));
      }
    });

    on<ResetToPrompt>((e, emit) {
      // keep prompt, reset generation status
      emit(state.copyWith(status: GenerateStatus.idle, imagePath: null, errorMessage: null));
    });
  }
}
