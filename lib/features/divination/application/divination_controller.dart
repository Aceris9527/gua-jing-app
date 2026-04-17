import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/services/haptics_service.dart';
import '../../history/data/divination_history_repository.dart';
import '../../result/data/hexagram_repository.dart';
import '../../result/data/interpretation_repository.dart';
import 'divination_engine.dart';
import 'divination_state.dart';
import '../domain/coin_throw.dart';
import '../domain/divination_context_details.dart';
import '../domain/divination_topic.dart';

final hapticsServiceProvider = Provider<HapticsService>((ref) {
  return const HapticsService();
});

final divinationControllerProvider =
    NotifierProvider<DivinationController, DivinationState>(
      DivinationController.new,
    );

class DivinationController extends Notifier<DivinationState> {
  final Random _random = Random.secure();

  HexagramRepository get _hexagramRepository =>
      ref.read(hexagramRepositoryProvider);

  InterpretationRepository get _interpretationRepository =>
      ref.read(interpretationRepositoryProvider);

  HapticsService get _hapticsService => ref.read(hapticsServiceProvider);

  @override
  DivinationState build() {
    return const DivinationState();
  }

  void updateQuestion(String value) {
    state = state.copyWith(
      question: state.question.copyWith(text: value),
      clearError: true,
    );
  }

  void updateTopic(DivinationTopic topic) {
    state = state.copyWith(
      question: state.question.copyWith(topic: topic),
      clearError: true,
    );
  }

  void updateContextDetails(DivinationContextDetails contextDetails) {
    state = state.copyWith(
      question: state.question.copyWith(contextDetails: contextDetails),
      clearError: true,
    );
  }

  List<bool> buildRandomCoinFaces() {
    return List<bool>.generate(3, (_) => _random.nextBool());
  }

  Future<void> castCoins() async {
    await castCoinsWithOutcomes(buildRandomCoinFaces());
  }

  Future<void> castCoinsWithOutcomes(List<bool> outcomes) async {
    if (state.isCasting || state.completedRounds >= 6) {
      return;
    }
    if (outcomes.length != 3) {
      throw ArgumentError('每次起卦必须提供 3 枚铜钱的结果');
    }

    state = state.copyWith(isCasting: true, clearError: true);
    try {
      await _hapticsService.pulse();
      final round = state.completedRounds + 1;
      final newThrows = [
        ...state.coinThrows,
        for (var coinIndex = 0; coinIndex < 3; coinIndex++)
          CoinThrow(
            round: round,
            coinIndex: coinIndex,
            isYang: outcomes[coinIndex],
          ),
      ];

      var nextState = state.copyWith(coinThrows: newThrows, isCasting: false);

      if (newThrows.length == 18) {
        final definitions = await _hexagramRepository.getLookup();
        final engine = DivinationEngine(definitions: definitions);
        final result = engine
            .generate(newThrows)
            .copyWith(
              question: state.question.text.trim(),
              topic: state.question.topic,
              generatedAt: DateTime.now(),
            );
        final interpretation = await _interpretationRepository.getByHexagram(
          primary: result.primaryCode,
          changed: result.changedCode,
          topic: state.question.topic,
        );
        nextState = nextState.copyWith(
          result: result,
          interpretation: interpretation,
          status: DivinationStatus.readyToReveal,
        );
        try {
          await ref
              .read(divinationHistoryRepositoryProvider)
              .save(
                result: result,
                interpretation: interpretation,
                contextDetails: state.question.contextDetails,
              );
          ref.invalidate(divinationHistoryListProvider);
        } catch (_) {
          // Keep the current result visible even if local history persistence fails.
        }
      }

      state = nextState;
    } catch (error) {
      state = state.copyWith(
        isCasting: false,
        status: DivinationStatus.error,
        errorMessage: error.toString(),
      );
    }
  }

  void reset() {
    state = const DivinationState();
  }

  void clearProgressPreservingQuestion() {
    state = DivinationState(question: state.question);
  }
}
