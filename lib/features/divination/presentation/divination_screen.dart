import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sensors_plus/sensors_plus.dart';
import 'package:share_plus/share_plus.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/l10n/app_localizations_x.dart';
import '../../../core/services/divination_context_service.dart';
import '../../../core/widgets/section_card.dart';
import '../../result/presentation/widgets/result_content.dart';
import '../../share/application/share_formatter.dart';
import '../application/divination_controller.dart';
import '../application/shake_gesture_analyzer.dart';
import '../domain/divination_context_details.dart';
import '../domain/divination_topic.dart';
import '../domain/line_result.dart';

enum _DivinationFlowStage { setup, ritual, result }

enum _RitualStage {
  intro,
  loadingCoins,
  waitingShake,
  shaking,
  pouring,
  lineFocus,
  lineDocking,
  finalExpand,
  result,
}

class DivinationScreen extends ConsumerStatefulWidget {
  const DivinationScreen({super.key});

  @override
  ConsumerState<DivinationScreen> createState() => _DivinationScreenState();
}

class _DivinationScreenState extends ConsumerState<DivinationScreen>
    with TickerProviderStateMixin {
  late final TextEditingController _questionController;
  late final AnimationController _guideController;
  final ShakeGestureAnalyzer _shakeAnalyzer = ShakeGestureAnalyzer();

  StreamSubscription<UserAccelerometerEvent>? _sensorSubscription;
  Timer? _clockTimer;

  _DivinationFlowStage _flowStage = _DivinationFlowStage.setup;
  _RitualStage _stage = _RitualStage.intro;
  bool _sensorAvailable = true;
  bool _transitionLocked = false;
  bool _isPreparingSetup = false;
  bool _isResolvingLocation = false;
  List<bool> _revealedCoinFaces = const [];
  DivinationContextDetails? _setupContext;

  @override
  void initState() {
    super.initState();
    _questionController = TextEditingController();
    _guideController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 920),
    )..repeat(reverse: true);
    _bindSensors();
    _refreshSetupContext();
    unawaited(_resolveSetupLocation());
    _clockTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted || _flowStage != _DivinationFlowStage.setup) {
        return;
      }
      _refreshSetupContext();
    });
  }

  @override
  void dispose() {
    _clockTimer?.cancel();
    _sensorSubscription?.cancel();
    _guideController.dispose();
    _questionController.dispose();
    super.dispose();
  }

  void _refreshSetupContext() {
    final service = ref.read(divinationContextServiceProvider);
    final current = service.buildSnapshot(
      now: DateTime.now(),
      locationLabel: _setupContext?.locationLabel,
      country: _setupContext?.country,
      administrativeArea: _setupContext?.administrativeArea,
      locality: _setupContext?.locality,
    );
    if (!mounted) {
      return;
    }
    setState(() {
      _setupContext = current;
    });
  }

  void _bindSensors() {
    _sensorSubscription?.cancel();
    try {
      _sensorSubscription =
          userAccelerometerEventStream(
            samplingPeriod: SensorInterval.gameInterval,
          ).listen(
            _handleMotionEvent,
            onError: (_) {
              if (!mounted) {
                return;
              }
              setState(() {
                _sensorAvailable = false;
              });
            },
          );
    } catch (_) {
      _sensorAvailable = false;
    }
  }

  void _handleMotionEvent(UserAccelerometerEvent event) {
    if (!mounted || _transitionLocked) {
      return;
    }
    if (_stage != _RitualStage.waitingShake && _stage != _RitualStage.shaking) {
      return;
    }

    final magnitude = math.sqrt(
      event.x * event.x + event.y * event.y + event.z * event.z,
    );
    final signal = _shakeAnalyzer.ingest(
      magnitude: magnitude,
      timestamp: DateTime.now(),
    );

    if (signal == ShakeEventSignal.started && _stage != _RitualStage.shaking) {
      setState(() {
        _stage = _RitualStage.shaking;
      });
    } else if (signal == ShakeEventSignal.stopped) {
      unawaited(_completeShakeRound());
    }
  }

  Future<void> _proceedToRitual() async {
    if (_isPreparingSetup || _setupContext == null) {
      return;
    }
    final controller = ref.read(divinationControllerProvider.notifier);
    setState(() {
      _isPreparingSetup = true;
    });
    controller.updateContextDetails(
      ref
          .read(divinationContextServiceProvider)
          .buildSnapshot(
            now: DateTime.now(),
            locationLabel: _setupContext?.locationLabel,
            country: _setupContext?.country,
            administrativeArea: _setupContext?.administrativeArea,
            locality: _setupContext?.locality,
          ),
    );
    if (!mounted) {
      return;
    }
    setState(() {
      _isPreparingSetup = false;
      _flowStage = _DivinationFlowStage.ritual;
      _stage = _RitualStage.intro;
      _revealedCoinFaces = const [];
    });
  }

  Future<void> _resolveSetupLocation() async {
    if (_isResolvingLocation) {
      return;
    }
    final base =
        _setupContext ??
        ref
            .read(divinationContextServiceProvider)
            .buildSnapshot(now: DateTime.now());
    setState(() {
      _isResolvingLocation = true;
    });
    final enriched = await ref
        .read(divinationContextServiceProvider)
        .enrichWithLocation(base);
    ref
        .read(divinationControllerProvider.notifier)
        .updateContextDetails(enriched);
    if (!mounted) {
      return;
    }
    setState(() {
      _setupContext = enriched;
      _isResolvingLocation = false;
    });
  }

  Future<void> _startDivination() async {
    if (_transitionLocked) {
      return;
    }
    final controller = ref.read(divinationControllerProvider.notifier);
    controller.clearProgressPreservingQuestion();
    _shakeAnalyzer.reset();
    setState(() {
      _stage = _RitualStage.loadingCoins;
      _revealedCoinFaces = const [];
    });
    await Future<void>.delayed(const Duration(milliseconds: 620));
    if (!mounted) {
      return;
    }
    setState(() {
      _stage = _RitualStage.waitingShake;
    });
  }

  Future<void> _simulateShake() async {
    if (_transitionLocked || _stage == _RitualStage.pouring) {
      return;
    }
    _shakeAnalyzer.reset();
    setState(() {
      _stage = _RitualStage.shaking;
    });
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (!mounted) {
      return;
    }
    await _completeShakeRound();
  }

  Future<void> _completeShakeRound() async {
    if (_transitionLocked) {
      return;
    }
    _transitionLocked = true;
    final controller = ref.read(divinationControllerProvider.notifier);
    final outcomes = controller.buildRandomCoinFaces();

    try {
      if (mounted) {
        setState(() {
          _stage = _RitualStage.pouring;
          _revealedCoinFaces = outcomes;
        });
      }
      await Future<void>.delayed(const Duration(milliseconds: 880));
      await controller.castCoinsWithOutcomes(outcomes);
      if (!mounted) {
        return;
      }
      setState(() {
        _stage = _RitualStage.lineFocus;
      });
      await Future<void>.delayed(const Duration(milliseconds: 1500));
      if (!mounted) {
        return;
      }
      setState(() {
        _stage = _RitualStage.lineDocking;
      });
      await Future<void>.delayed(const Duration(milliseconds: 760));
      if (!mounted) {
        return;
      }

      final state = ref.read(divinationControllerProvider);
      if (state.completedRounds >= 6 && state.result != null) {
        setState(() {
          _stage = _RitualStage.finalExpand;
          _revealedCoinFaces = const [];
        });
        await Future<void>.delayed(const Duration(milliseconds: 620));
        if (!mounted) {
          return;
        }
        setState(() {
          _stage = _RitualStage.result;
          _flowStage = _DivinationFlowStage.result;
        });
      } else {
        setState(() {
          _stage = _RitualStage.loadingCoins;
          _revealedCoinFaces = const [];
        });
        await Future<void>.delayed(const Duration(milliseconds: 420));
        if (!mounted) {
          return;
        }
        setState(() {
          _stage = _RitualStage.waitingShake;
        });
      }
    } finally {
      _transitionLocked = false;
    }
  }

  void _resetAll() {
    ref.read(divinationControllerProvider.notifier).reset();
    _shakeAnalyzer.reset();
    _questionController.clear();
    _refreshSetupContext();
    setState(() {
      _flowStage = _DivinationFlowStage.setup;
      _stage = _RitualStage.intro;
      _revealedCoinFaces = const [];
      _isPreparingSetup = false;
    });
    unawaited(_resolveSetupLocation());
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(divinationControllerProvider);
    final controller = ref.read(divinationControllerProvider.notifier);
    final formatter = ref.watch(shareFormatterProvider);
    final l10n = context.l10n;

    if (_flowStage == _DivinationFlowStage.setup) {
      return _SetupScaffold(
        questionController: _questionController,
        topic: state.question.topic,
        contextDetails: _setupContext,
        isPreparing: _isPreparingSetup,
        isResolvingLocation: _isResolvingLocation,
        onQuestionChanged: controller.updateQuestion,
        onTopicChanged: controller.updateTopic,
        onNext: _proceedToRitual,
      );
    }

    if (_flowStage == _DivinationFlowStage.result &&
        state.result != null &&
        state.interpretation != null) {
      final payload = formatter.build(
        state.result!,
        state.interpretation!,
        l10n: l10n,
      );
      return Scaffold(
        appBar: AppBar(
          title: Text(l10n.hexagramInterpretationTitle),
          actions: [
            TextButton(
              onPressed: _resetAll,
              child: Text(l10n.restartDivination),
            ),
          ],
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: ResultContent(
              result: state.result!,
              interpretation: state.interpretation!,
              contextDetails: state.question.contextDetails,
              onShare: () async {
                await SharePlus.instance.share(
                  ShareParams(subject: payload.subject, text: payload.text),
                );
              },
            ),
          ),
        ),
      );
    }

    final allLines = state.lineResults;
    final stagedLines = _stage == _RitualStage.lineFocus && allLines.isNotEmpty
        ? allLines.sublist(0, allLines.length - 1)
        : allLines;
    final focusedLines =
        (_stage == _RitualStage.lineFocus ||
            _stage == _RitualStage.lineDocking ||
            _stage == _RitualStage.finalExpand)
        ? allLines
        : const <LineResult>[];

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.shakePageTitle),
        actions: [
          TextButton(onPressed: _resetAll, child: Text(l10n.refillForm)),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _RitualScene(
                stage: _stage,
                guideController: _guideController,
                visibleLines: stagedLines,
                focusedLines: focusedLines,
                latestLine: state.latestLine,
                revealedCoinFaces: _revealedCoinFaces,
                completedRounds: state.completedRounds,
                sensorAvailable: _sensorAvailable,
                onStart: _startDivination,
                onSimulateShake: _simulateShake,
              ),
              const SizedBox(height: 20),
              SectionCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.coinRulesTitle,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 10),
                    Text(l10n.coinRuleOldYang),
                    Text(l10n.coinRuleYoungYang),
                    Text(l10n.coinRuleYoungYin),
                    Text(l10n.coinRuleOldYin),
                    if (state.errorMessage != null) ...[
                      const SizedBox(height: 10),
                      Text(
                        state.errorMessage!,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SetupScaffold extends StatelessWidget {
  const _SetupScaffold({
    required this.questionController,
    required this.topic,
    required this.contextDetails,
    required this.isPreparing,
    required this.isResolvingLocation,
    required this.onQuestionChanged,
    required this.onTopicChanged,
    required this.onNext,
  });

  final TextEditingController questionController;
  final DivinationTopic topic;
  final DivinationContextDetails? contextDetails;
  final bool isPreparing;
  final bool isResolvingLocation;
  final ValueChanged<String> onQuestionChanged;
  final ValueChanged<DivinationTopic> onTopicChanged;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.divinationSetupTitle)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.divinationTopicTitle,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final item in DivinationTopic.values)
                          ChoiceChip(
                            label: Text(item.label(context.l10n)),
                            selected: item == topic,
                            onSelected: (_) => onTopicChanged(item),
                          ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Text(
                      context.l10n.optionalQuestionTitle,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: questionController,
                      maxLines: 3,
                      onChanged: onQuestionChanged,
                      decoration: InputDecoration(
                        hintText: context.l10n.optionalQuestionHint,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              SectionCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.currentInfoTitle,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 14),
                    _InfoRow(
                      label: context.l10n.timezoneFieldLabel,
                      value:
                          contextDetails?.timezoneLabel ??
                          context.l10n.loadingLabel,
                    ),
                    const SizedBox(height: 10),
                    _InfoRow(
                      label: context.l10n.currentTimeFieldLabel,
                      value:
                          contextDetails?.solarLabel ??
                          context.l10n.loadingLabel,
                    ),
                    const SizedBox(height: 10),
                    _InfoRow(
                      label: context.l10n.lunarFieldLabel,
                      value:
                          contextDetails?.lunarLabel ??
                          context.l10n.calculatingLabel,
                    ),
                    const SizedBox(height: 10),
                    _InfoRow(
                      label: context.l10n.locationFieldLabel,
                      value:
                          contextDetails?.locationLabel ??
                          (isResolvingLocation
                              ? context.l10n.locationResolving
                              : context.l10n.locationPermissionHint),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: isPreparing ? null : onNext,
                child: Text(
                  isPreparing
                      ? context.l10n.enteringShakePageButton
                      : context.l10n.nextStepButton,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 76,
          child: Text(label, style: Theme.of(context).textTheme.bodyMedium),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(value, style: Theme.of(context).textTheme.bodyLarge),
        ),
      ],
    );
  }
}

class _RitualScene extends StatelessWidget {
  const _RitualScene({
    required this.stage,
    required this.guideController,
    required this.visibleLines,
    required this.focusedLines,
    required this.latestLine,
    required this.revealedCoinFaces,
    required this.completedRounds,
    required this.sensorAvailable,
    required this.onStart,
    required this.onSimulateShake,
  });

  final _RitualStage stage;
  final AnimationController guideController;
  final List<LineResult> visibleLines;
  final List<LineResult> focusedLines;
  final LineResult? latestLine;
  final List<bool> revealedCoinFaces;
  final int completedRounds;
  final bool sensorAvailable;
  final VoidCallback onStart;
  final VoidCallback onSimulateShake;

  bool get _showGuide =>
      stage == _RitualStage.waitingShake || stage == _RitualStage.shaking;

  bool get _hideProps =>
      stage == _RitualStage.finalExpand || stage == _RitualStage.result;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return SectionCard(
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                context.l10n.shakeDivinationTitle,
                style: textTheme.titleLarge,
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: AppColors.outline),
                ),
                child: Text(
                  '$completedRounds / 6',
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.accent,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(_sceneLabel(context), style: textTheme.bodyMedium),
          const SizedBox(height: 16),
          SizedBox(
            height: 420,
            child: Stack(
              children: [
                const _RitualBackdrop(),
                if (visibleLines.isNotEmpty)
                  AnimatedAlign(
                    duration: const Duration(milliseconds: 640),
                    curve: Curves.easeInOutCubic,
                    alignment: stage == _RitualStage.finalExpand
                        ? Alignment.center
                        : const Alignment(-0.9, -0.94),
                    child: AnimatedScale(
                      duration: const Duration(milliseconds: 640),
                      scale:
                          stage == _RitualStage.finalExpand ||
                              stage == _RitualStage.result
                          ? 1.26
                          : 0.64,
                      curve: Curves.easeInOutCubic,
                      child: _MiniHexagram(lines: visibleLines),
                    ),
                  ),
                if (focusedLines.isNotEmpty)
                  AnimatedAlign(
                    duration: const Duration(milliseconds: 720),
                    curve: Curves.easeInOutCubic,
                    alignment: stage == _RitualStage.lineDocking
                        ? const Alignment(-0.9, -0.94)
                        : Alignment.center,
                    child: AnimatedScale(
                      duration: const Duration(milliseconds: 720),
                      scale: stage == _RitualStage.lineDocking
                          ? 0.64
                          : stage == _RitualStage.finalExpand
                          ? 1.32
                          : 1.12,
                      curve: Curves.easeInOutCubic,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _MiniHexagram(lines: focusedLines),
                          if (latestLine != null &&
                              stage != _RitualStage.finalExpand) ...[
                            const SizedBox(height: 10),
                            Text(
                              latestLine!.label(context.l10n),
                              style: textTheme.titleLarge?.copyWith(
                                color: AppColors.accent,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                if (!_hideProps) ...[
                  for (var index = 0; index < 3; index++)
                    _AnimatedCoin(
                      index: index,
                      stage: stage,
                      isYang: revealedCoinFaces.length == 3
                          ? revealedCoinFaces[index]
                          : null,
                    ),
                  _AnimatedShell(stage: stage),
                ],
                if (_showGuide)
                  _ShakeGuideOverlay(
                    controller: guideController,
                    isShaking: stage == _RitualStage.shaking,
                    sensorAvailable: sensorAvailable,
                    onSimulate: onSimulateShake,
                  ),
                if (stage == _RitualStage.intro)
                  Align(
                    alignment: const Alignment(0, 0.92),
                    child: ElevatedButton(
                      onPressed: onStart,
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 24),
                        child: Text(context.l10n.startDivinationButton),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _sceneLabel(BuildContext context) {
    final l10n = context.l10n;
    switch (stage) {
      case _RitualStage.intro:
        return l10n.ritualIntroLabel;
      case _RitualStage.loadingCoins:
        return l10n.ritualLoadingCoinsLabel;
      case _RitualStage.waitingShake:
        return l10n.ritualWaitingShakeLabel;
      case _RitualStage.shaking:
        return l10n.ritualShakingLabel;
      case _RitualStage.pouring:
        return l10n.ritualPouringLabel;
      case _RitualStage.lineFocus:
        return l10n.ritualLineFocusLabel;
      case _RitualStage.lineDocking:
        return l10n.ritualLineDockingLabel;
      case _RitualStage.finalExpand:
        return l10n.ritualFinalExpandLabel;
      case _RitualStage.result:
        return l10n.ritualResultReadyLabel;
    }
  }
}

class _RitualBackdrop extends StatelessWidget {
  const _RitualBackdrop();

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          gradient: const RadialGradient(
            center: Alignment(0, -0.1),
            radius: 1.1,
            colors: [Color(0x553E6B6D), Color(0x22192D35), Color(0x00192027)],
          ),
          border: Border.all(color: AppColors.outline.withValues(alpha: 0.5)),
        ),
        child: CustomPaint(painter: _RitualPatternPainter()),
      ),
    );
  }
}

class _AnimatedCoin extends StatelessWidget {
  const _AnimatedCoin({
    required this.index,
    required this.stage,
    required this.isYang,
  });

  final int index;
  final _RitualStage stage;
  final bool? isYang;

  @override
  Widget build(BuildContext context) {
    final introOffsets = const [
      Alignment(-0.44, -0.78),
      Alignment(0, -0.86),
      Alignment(0.44, -0.78),
    ];
    final shellAlignment = const Alignment(0, 0.56);
    final pourOffsets = const [
      Alignment(-0.52, 0.12),
      Alignment(-0.02, -0.04),
      Alignment(0.48, 0.16),
    ];
    final alignment = switch (stage) {
      _RitualStage.intro => introOffsets[index],
      _RitualStage.loadingCoins => shellAlignment,
      _RitualStage.waitingShake || _RitualStage.shaking => shellAlignment,
      _RitualStage.pouring ||
      _RitualStage.lineFocus ||
      _RitualStage.lineDocking => pourOffsets[index],
      _RitualStage.finalExpand || _RitualStage.result => shellAlignment,
    };
    final opacity = switch (stage) {
      _RitualStage.intro => 1.0,
      _RitualStage.loadingCoins => 1.0,
      _RitualStage.waitingShake || _RitualStage.shaking => 0.0,
      _RitualStage.pouring => 1.0,
      _RitualStage.lineFocus || _RitualStage.lineDocking => 0.75,
      _RitualStage.finalExpand || _RitualStage.result => 0.0,
    };
    final scale = switch (stage) {
      _RitualStage.intro => 1.0,
      _RitualStage.loadingCoins => 0.76,
      _RitualStage.waitingShake || _RitualStage.shaking => 0.3,
      _RitualStage.pouring => 0.96,
      _RitualStage.lineFocus || _RitualStage.lineDocking => 0.78,
      _RitualStage.finalExpand || _RitualStage.result => 0.2,
    };
    final turns = switch (stage) {
      _RitualStage.pouring => [-0.08, 0.02, 0.11][index],
      _RitualStage.shaking => [-0.03, 0.05, -0.02][index],
      _ => 0.0,
    };

    return AnimatedAlign(
      duration: const Duration(milliseconds: 640),
      curve: Curves.easeInOutCubic,
      alignment: alignment,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 280),
        opacity: opacity,
        child: AnimatedScale(
          duration: const Duration(milliseconds: 520),
          scale: scale,
          curve: stage == _RitualStage.pouring ? Curves.bounceOut : Curves.ease,
          child: AnimatedRotation(
            duration: const Duration(milliseconds: 520),
            turns: turns,
            child: _CoinFace(isYang: isYang),
          ),
        ),
      ),
    );
  }
}

class _AnimatedShell extends StatelessWidget {
  const _AnimatedShell({required this.stage});

  final _RitualStage stage;

  @override
  Widget build(BuildContext context) {
    final opacity =
        stage == _RitualStage.finalExpand || stage == _RitualStage.result
        ? 0.0
        : 1.0;
    final turns = switch (stage) {
      _RitualStage.shaking => 0.03,
      _RitualStage.pouring => -0.09,
      _ => 0.0,
    };

    return AnimatedAlign(
      duration: const Duration(milliseconds: 640),
      curve: Curves.easeInOutCubic,
      alignment: const Alignment(0, 0.58),
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 320),
        opacity: opacity,
        child: AnimatedRotation(
          duration: const Duration(milliseconds: 520),
          turns: turns,
          child: const _ShellView(),
        ),
      ),
    );
  }
}

class _ShakeGuideOverlay extends StatelessWidget {
  const _ShakeGuideOverlay({
    required this.controller,
    required this.isShaking,
    required this.sensorAvailable,
    required this.onSimulate,
  });

  final AnimationController controller;
  final bool isShaking;
  final bool sensorAvailable;
  final VoidCallback onSimulate;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: const Alignment(0, -0.08),
      child: Container(
        width: 250,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: const Color(0xD9142329),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.outline),
          boxShadow: const [
            BoxShadow(
              color: Color(0x44000000),
              blurRadius: 24,
              offset: Offset(0, 14),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedBuilder(
              animation: controller,
              builder: (context, child) {
                final swing = math.sin(controller.value * math.pi * 2) * 10;
                return Transform.translate(
                  offset: Offset(swing, 0),
                  child: Transform.rotate(
                    angle: math.sin(controller.value * math.pi * 2) * 0.12,
                    child: child,
                  ),
                );
              },
              child: Icon(
                Icons.smartphone_rounded,
                size: 58,
                color: isShaking ? AppColors.success : AppColors.accent,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              isShaking
                  ? context.l10n.shakeGuideActive
                  : context.l10n.shakeGuideIdle,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              sensorAvailable
                  ? context.l10n.shakeGuideDescription
                  : context.l10n.shakeGuideFallbackDescription,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: onSimulate,
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.textPrimary,
                side: const BorderSide(color: AppColors.outline),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              child: Text(
                sensorAvailable
                    ? context.l10n.shakeGuideSimulateButton
                    : context.l10n.shakeGuideSimulateOnlyButton,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CoinFace extends StatelessWidget {
  const _CoinFace({this.isYang});

  final bool? isYang;

  @override
  Widget build(BuildContext context) {
    final showFace = isYang != null;
    final label = switch (isYang) {
      true => context.l10n.coinFaceYang,
      false => context.l10n.coinFaceYin,
      null => '',
    };

    return Container(
      width: 72,
      height: 72,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFF2C97C), Color(0xFF9E6A27)],
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x55000000),
            blurRadius: 16,
            offset: Offset(0, 8),
          ),
        ],
        border: Border.all(color: const Color(0xFFFBE4B7), width: 1.5),
      ),
      child: Center(
        child: Container(
          width: 22,
          height: 22,
          decoration: BoxDecoration(
            color: const Color(0xFF3C2912),
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: const Color(0xFFF7D289), width: 1),
          ),
          alignment: Alignment.center,
          child: showFace
              ? Text(
                  label,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                )
              : null,
        ),
      ),
    );
  }
}

class _ShellView extends StatelessWidget {
  const _ShellView();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 230,
      height: 150,
      child: CustomPaint(painter: _ShellPainter()),
    );
  }
}

class _MiniHexagram extends StatelessWidget {
  const _MiniHexagram({required this.lines});

  final List<LineResult> lines;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 130,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xCC112027),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.outline),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final line in lines.reversed) ...[
            _MiniHexagramLine(line: line),
            if (line != lines.first) const SizedBox(height: 8),
          ],
        ],
      ),
    );
  }
}

class _MiniHexagramLine extends StatelessWidget {
  const _MiniHexagramLine({required this.line});

  final LineResult line;

  @override
  Widget build(BuildContext context) {
    final color = line.isChanging ? AppColors.accent : AppColors.textPrimary;
    if (line.isYang) {
      return Container(
        height: 8,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(999),
        ),
      );
    }
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 8,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(999),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Container(
            height: 8,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(999),
            ),
          ),
        ),
      ],
    );
  }
}

class _ShellPainter extends CustomPainter {
  const _ShellPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final shellRect = Rect.fromLTWH(0, 28, size.width, size.height - 24);
    final shellPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFF6B5E3E), Color(0xFF2E2415)],
      ).createShader(shellRect);
    final rimPaint = Paint()
      ..color = const Color(0xFFB58A4A)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final path = Path()
      ..moveTo(14, size.height - 22)
      ..quadraticBezierTo(size.width / 2, -8, size.width - 14, size.height - 22)
      ..quadraticBezierTo(size.width / 2, size.height + 8, 14, size.height - 22)
      ..close();

    canvas.drawShadow(path, Colors.black, 18, false);
    canvas.drawPath(path, shellPaint);
    canvas.drawPath(path, rimPaint);

    final patternPaint = Paint()
      ..color = const Color(0x33F6D27B)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;

    for (var row = 0; row < 4; row++) {
      final top = 44.0 + row * 20.0;
      final width = size.width - 46 - row * 6;
      final left = (size.width - width) / 2;
      canvas.drawArc(
        Rect.fromLTWH(left, top, width, 22.0),
        math.pi,
        math.pi,
        false,
        patternPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _RitualPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0x113DA0A5)
      ..strokeWidth = 1;
    const step = 32.0;
    for (double x = -size.height; x < size.width + size.height; x += step) {
      canvas.drawLine(
        Offset(x, 0),
        Offset(x - size.height, size.height),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
