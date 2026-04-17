import '../domain/coin_throw.dart';
import '../domain/divination_question.dart';
import '../domain/line_result.dart';
import '../../result/domain/hexagram_result.dart';
import '../../result/domain/interpretation_entry.dart';

enum DivinationStatus { editing, readyToReveal, error }

class DivinationState {
  const DivinationState({
    this.question = const DivinationQuestion(),
    this.coinThrows = const [],
    this.result,
    this.interpretation,
    this.status = DivinationStatus.editing,
    this.isCasting = false,
    this.errorMessage,
  });

  final DivinationQuestion question;
  final List<CoinThrow> coinThrows;
  final HexagramResult? result;
  final InterpretationEntry? interpretation;
  final DivinationStatus status;
  final bool isCasting;
  final String? errorMessage;

  int get completedRounds => coinThrows.length ~/ 3;

  List<LineResult> get lineResults {
    if (coinThrows.isEmpty) {
      return const [];
    }

    final results = <LineResult>[];
    for (var index = 0; index < coinThrows.length; index += 3) {
      final round = coinThrows.skip(index).take(3).toList();
      if (round.length < 3) {
        continue;
      }
      final yangCount = round.where((item) => item.isYang).length;
      final isYang = yangCount >= 2;
      final isChanging = yangCount == 0 || yangCount == 3;
      final value = switch (yangCount) {
        3 => 9,
        2 => 7,
        1 => 8,
        _ => 6,
      };
      results.add(
        LineResult(
          index: results.length,
          value: value,
          isYang: isYang,
          isChanging: isChanging,
        ),
      );
    }
    return results;
  }

  LineResult? get latestLine => lineResults.isEmpty ? null : lineResults.last;

  bool get canReveal => status == DivinationStatus.readyToReveal;

  DivinationState copyWith({
    DivinationQuestion? question,
    List<CoinThrow>? coinThrows,
    HexagramResult? result,
    InterpretationEntry? interpretation,
    DivinationStatus? status,
    bool? isCasting,
    String? errorMessage,
    bool clearResult = false,
    bool clearError = false,
  }) {
    return DivinationState(
      question: question ?? this.question,
      coinThrows: coinThrows ?? this.coinThrows,
      result: clearResult ? null : result ?? this.result,
      interpretation: clearResult
          ? null
          : interpretation ?? this.interpretation,
      status: status ?? this.status,
      isCasting: isCasting ?? this.isCasting,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }
}
