import 'package:flutter/material.dart';
import '../video_preview/video_preview_screen.dart';

class VideoGenerationScreen extends StatefulWidget {
  const VideoGenerationScreen({Key? key}) : super(key: key);

  @override
  State<VideoGenerationScreen> createState() => _VideoGenerationScreenState();
}

class _VideoGenerationScreenState extends State<VideoGenerationScreen>
    with SingleTickerProviderStateMixin {
  int _currentStep = 0;
  double _progress = 0;
  late AnimationController _iconAnimationController;

  final List<GenerationStep> _steps = [
    GenerationStep(label: 'Analyzing script', duration: 2000),
    GenerationStep(label: 'Generating voiceover', duration: 3000),
    GenerationStep(label: 'Creating visuals', duration: 4000),
    GenerationStep(label: 'Adding effects & transitions', duration: 3000),
    GenerationStep(label: 'Finalizing video', duration: 2000),
  ];

  @override
  void initState() {
    super.initState();
    _iconAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    )..repeat();
    _startGeneration();
  }

  @override
  void dispose() {
    _iconAnimationController.dispose();
    super.dispose();
  }

  void _startGeneration() async {
    for (int i = 0; i < _steps.length; i++) {
      setState(() {
        _currentStep = i;
      });

      final stepProgress = (i / _steps.length) * 100;
      final nextStepProgress = ((i + 1) / _steps.length) * 100;
      final stepDuration = _steps[i].duration;
      final incrementPerFrame = (nextStepProgress - stepProgress) / (stepDuration / 50);

      for (int frame = 0; frame < stepDuration ~/ 50; frame++) {
        await Future.delayed(const Duration(milliseconds: 50));
        if (mounted) {
          setState(() {
            _progress = stepProgress + (frame * incrementPerFrame);
          });
        }
      }
    }

    await Future.delayed(const Duration(milliseconds: 500));
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const VideoPreviewScreen(videoId: 'generated-video'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFFAF5FF),
              Color(0xFFFFFFFF),
              Color(0xFFEFF6FF),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Animated Icon
                Stack(
                  alignment: Alignment.center,
                  children: [
                    AnimatedBuilder(
                      animation: _iconAnimationController,
                      builder: (context, child) {
                        return Transform.rotate(
                          angle: _iconAnimationController.value * 2 * 3.14159,
                          child: Container(
                            width: 112,
                            height: 112,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(24),
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  const Color(0xFF9333EA).withOpacity(0.2),
                                  const Color(0xFF3B82F6).withOpacity(0.2),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    TweenAnimationBuilder<double>(
                      duration: const Duration(milliseconds: 600),
                      tween: Tween(begin: 0.8, end: 1.0),
                      builder: (context, value, child) {
                        return Transform.scale(
                          scale: value,
                          child: Container(
                            width: 96,
                            height: 96,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(24),
                              gradient: const LinearGradient(
                                colors: [Color(0xFF9333EA), Color(0xFF7C3AED), Color(0xFF3B82F6)],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFF9333EA).withOpacity(0.4),
                                  blurRadius: 30,
                                  offset: const Offset(0, 10),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.auto_awesome,
                              size: 48,
                              color: Colors.white,
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 48),

                // Title
                const Text(
                  'Creating Your Video',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF111827),
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),

                // Subtitle
                const Text(
                  'AI is working its magic...',
                  style: TextStyle(
                    fontSize: 18,
                    color: Color(0xFF6B7280),
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 48),

                // Progress Bar
                Container(
                  height: 12,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE5E7EB),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(
                      value: _progress / 100,
                      backgroundColor: Colors.transparent,
                      valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF9333EA)),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Progress Text
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${_progress.toInt()}% complete',
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                    Row(
                      children: const [
                        Icon(Icons.flash_on, color: Color(0xFF9333EA), size: 16),
                        SizedBox(width: 4),
                        Text(
                          'Turbo Mode',
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF9333EA),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 48),

                // Steps
                ..._steps.asMap().entries.map((entry) {
                  final index = entry.key;
                  final step = entry.value;
                  final isComplete = index < _currentStep;
                  final isCurrent = index == _currentStep;
                  final isPending = index > _currentStep;

                  return TweenAnimationBuilder<double>(
                    duration: Duration(milliseconds: 300 + (index * 100)),
                    tween: Tween(begin: 0, end: 1),
                    builder: (context, value, child) {
                      return Opacity(
                        opacity: value,
                        child: Transform.translate(
                          offset: Offset(-20 * (1 - value), 0),
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              gradient: isCurrent
                                  ? const LinearGradient(
                                      colors: [Color(0xFFFAF5FF), Color(0xFFEFF6FF)],
                                    )
                                  : isComplete
                                      ? const LinearGradient(
                                          colors: [Color(0xFFD1FAE5), Color(0xFFA7F3D0)],
                                        )
                                      : null,
                              color: isPending ? Colors.white : null,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: isCurrent
                                    ? const Color(0xFFDDD6FE)
                                    : isComplete
                                        ? const Color(0xFF6EE7B7)
                                        : const Color(0xFFF3F4F6),
                                width: isCurrent ? 2 : 1,
                              ),
                              boxShadow: isCurrent
                                  ? [
                                      BoxShadow(
                                        color: const Color(0xFF9333EA).withOpacity(0.15),
                                        blurRadius: 15,
                                        offset: const Offset(0, 5),
                                      ),
                                    ]
                                  : [],
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    gradient: isComplete
                                        ? const LinearGradient(
                                            colors: [Color(0xFF10B981), Color(0xFF059669)],
                                          )
                                        : isCurrent
                                            ? const LinearGradient(
                                                colors: [Color(0xFF9333EA), Color(0xFF3B82F6)],
                                              )
                                            : null,
                                    color: isPending ? const Color(0xFFE5E7EB) : null,
                                  ),
                                  child: isComplete
                                      ? const Icon(
                                          Icons.check_circle,
                                          color: Colors.white,
                                          size: 24,
                                        )
                                      : isCurrent
                                          ? TweenAnimationBuilder<double>(
                                              duration: const Duration(milliseconds: 1000),
                                              tween: Tween(begin: 0.5, end: 1.0),
                                              builder: (context, scaleValue, child) {
                                                return Transform.scale(
                                                  scale: scaleValue,
                                                  child: Container(
                                                    width: 16,
                                                    height: 16,
                                                    decoration: const BoxDecoration(
                                                      color: Colors.white,
                                                      shape: BoxShape.circle,
                                                    ),
                                                  ),
                                                );
                                              },
                                            )
                                          : Container(
                                              width: 16,
                                              height: 16,
                                              decoration: BoxDecoration(
                                                color: Colors.white.withOpacity(0.7),
                                                shape: BoxShape.circle,
                                              ),
                                            ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Text(
                                    step.label,
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: isCurrent || isComplete
                                          ? const Color(0xFF111827)
                                          : const Color(0xFF6B7280),
                                      fontWeight: isCurrent ? FontWeight.w600 : FontWeight.normal,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  );
                }).toList(),

                const SizedBox(height: 32),

                // Fun Fact
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFFFFFFF), Color(0xFFFAF5FF)],
                    ),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFFDDD6FE), width: 2),
                  ),
                  child: Row(
                    children: [
                      const Text('💡', style: TextStyle(fontSize: 32)),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Did you know?',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF111827),
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'AI can generate videos 1000x faster than traditional editing!',
                              style: TextStyle(
                                fontSize: 14,
                                color: Color(0xFF6B7280),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class GenerationStep {
  final String label;
  final int duration;

  GenerationStep({required this.label, required this.duration});
}
