import 'package:flutter/material.dart';
import '../video_generation/video_generation_screen.dart';
import 'package:flutter/services.dart';
class CreateVideoScreen extends StatefulWidget {
  const CreateVideoScreen({Key? key}) : super(key: key);

  @override
  State<CreateVideoScreen> createState() => _CreateVideoScreenState();
}

class _CreateVideoScreenState extends State<CreateVideoScreen> {
  int _currentStep = 0;
  String _selectedTemplate = '';
  String _selectedMood = '';
  String _script = '';
  String _selectedVoice = '';

  void _nextStep() {
    if (_currentStep < 2) {
      setState(() {
        _currentStep++;
      });
    } else {
      // Navigate to generation screen
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const VideoGenerationScreen(),
        ),
      );
    }
  }

  void _previousStep() {
    if (_currentStep > 0) {
      setState(() {
        _currentStep--;
      });
    } else {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF111827)),
          onPressed: _previousStep,
        ),
        title: Text(
          ['Choose Template', 'Write Script', 'Select Voice'][_currentStep],
          style: const TextStyle(
            color: Color(0xFF111827),
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4),
          child: LinearProgressIndicator(
            value: (_currentStep + 1) / 3,
            backgroundColor: const Color(0xFFE5E7EB),
            valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF9333EA)),
          ),
        ),
      ),
      body: IndexedStack(
        index: _currentStep,
        children: [
          _TemplateSelectionStep(
            selectedTemplate: _selectedTemplate,
            selectedMood: _selectedMood,
            onTemplateSelected: (template) {
              setState(() {
                _selectedTemplate = template;
              });
            },
            onMoodSelected: (mood) {
              setState(() {
                _selectedMood = mood;
              });
            },
            onNext: _nextStep,
          ),
          _ScriptInputStep(
            script: _script,
            onScriptChanged: (script) {
              setState(() {
                _script = script;
              });
            },
            onNext: _nextStep,
            onBack: _previousStep,
          ),
          _VoiceSelectionStep(
            selectedVoice: _selectedVoice,
            onVoiceSelected: (voice) {
              setState(() {
                _selectedVoice = voice;
              });
            },
            onGenerate: _nextStep,
            onBack: _previousStep,
          ),
        ],
      ),
    );
  }
}

class _TemplateSelectionStep extends StatelessWidget {
  final String selectedTemplate;
  final String selectedMood;
  final Function(String) onTemplateSelected;
  final Function(String) onMoodSelected;
  final VoidCallback onNext;

  const _TemplateSelectionStep({
    required this.selectedTemplate,
    required this.selectedMood,
    required this.onTemplateSelected,
    required this.onMoodSelected,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    final templates = [
      {
        'id': 'reel',
        'name': 'Instagram Reel',
        'icon': Icons.photo_library,
        'duration': '15-60s',
        'description': 'Vertical format perfect for Instagram',
      },
      {
        'id': 'short',
        'name': 'YouTube Short',
        'icon': Icons.play_circle,
        'duration': '15-60s',
        'description': 'Snackable content for YouTube',
      },
      {
        'id': 'ad',
        'name': 'Product Ad',
        'icon': Icons.trending_up,
        'duration': '10-30s',
        'description': 'Marketing videos that convert',
      },
      {
        'id': 'story',
        'name': 'Storytelling',
        'icon': Icons.menu_book,
        'duration': '30-90s',
        'description': 'Engaging narrative content',
      },
    ];

    final moods = [
      {'id': 'energetic', 'name': 'Energetic', 'icon': Icons.flash_on, 'colors': [Color(0xFFF97316), Color(0xFFEF4444)]},
      {'id': 'professional', 'name': 'Professional', 'icon': Icons.business_center, 'colors': [Color(0xFF3B82F6), Color(0xFF6366F1)]},
      {'id': 'calm', 'name': 'Calm', 'icon': Icons.favorite, 'colors': [Color(0xFF10B981), Color(0xFF14B8A6)]},
      {'id': 'creative', 'name': 'Creative', 'icon': Icons.auto_awesome, 'colors': [Color(0xFFA855F7), Color(0xFFEC4899)]},
    ];

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Choose a Template',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF111827),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Pick the perfect format for your content',
              style: TextStyle(
                fontSize: 16,
                color: Color(0xFF6B7280),
              ),
            ),
            const SizedBox(height: 20),

            // Templates Grid
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.85,
              ),
              itemCount: templates.length,
              itemBuilder: (context, index) {
                final template = templates[index];
                final isSelected = selectedTemplate == template['id'];

                return GestureDetector(
                  onTap: () => onTemplateSelected(template['id'] as String),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isSelected ? const Color(0xFF9333EA) : const Color(0xFFE5E7EB),
                        width: isSelected ? 2 : 1,
                      ),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: const Color(0xFF9333EA).withOpacity(0.2),
                                blurRadius: 15,
                                offset: const Offset(0, 5),
                              ),
                            ]
                          : [],
                    ),
                    child: Column(
                      children: [
                        Expanded(
                          child: Container(
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                colors: [Color(0xFFF3F4F6), Color(0xFFE5E7EB)],
                              ),
                              borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                            ),
                            child: Stack(
                              children: [
                                Center(
                                  child: Icon(
                                    template['icon'] as IconData,
                                    size: 48,
                                    color: isSelected ? const Color(0xFF9333EA) : const Color(0xFF9CA3AF),
                                  ),
                                ),
                                if (isSelected)
                                  Positioned(
                                    top: 8,
                                    right: 8,
                                    child: Container(
                                      width: 24,
                                      height: 24,
                                      decoration: const BoxDecoration(
                                        color: Color(0xFF9333EA),
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(
                                        Icons.check,
                                        color: Colors.white,
                                        size: 16,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                template['name'] as String,
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: isSelected ? const Color(0xFF9333EA) : const Color(0xFF111827),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                template['description'] as String,
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: Color(0xFF6B7280),
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                template['duration'] as String,
                                style: TextStyle(
                                  fontSize: 11,
                                  color: isSelected ? const Color(0xFF9333EA) : const Color(0xFF6B7280),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 32),

            const Text(
              'Select a Mood',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF111827),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Set the tone and energy of your video',
              style: TextStyle(
                fontSize: 16,
                color: Color(0xFF6B7280),
              ),
            ),
            const SizedBox(height: 20),

            // Moods Grid
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 2,
              ),
              itemCount: moods.length,
              itemBuilder: (context, index) {
                final mood = moods[index];
                final isSelected = selectedMood == mood['id'];

                return GestureDetector(
                  onTap: () => onMoodSelected(mood['id'] as String),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: isSelected ? const Color(0xFFFAF5FF) : Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isSelected ? const Color(0xFF9333EA) : const Color(0xFFE5E7EB),
                        width: isSelected ? 2 : 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            gradient: LinearGradient(colors: mood['colors'] as List<Color>),
                          ),
                          child: Icon(
                            mood['icon'] as IconData,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          mood['name'] as String,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: isSelected ? const Color(0xFF9333EA) : const Color(0xFF111827),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 32),

            // Continue Button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: (selectedTemplate.isNotEmpty && selectedMood.isNotEmpty)
                    ? onNext
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  foregroundColor: Colors.white,
                  shadowColor: Colors.transparent,
                  disabledBackgroundColor: const Color(0xFFE5E7EB),
                  disabledForegroundColor: const Color(0xFF9CA3AF),
                  padding: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: selectedTemplate.isNotEmpty && selectedMood.isNotEmpty
                    ? Ink(
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF9333EA), Color(0xFF3B82F6)],
                          ),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Container(
                          alignment: Alignment.center,
                          child: const Text(
                            'Continue to Script',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      )
                    : Container(
                        alignment: Alignment.center,
                        child: const Text(
                          'Continue to Script',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ScriptInputStep extends StatefulWidget {
  final String script;
  final Function(String) onScriptChanged;
  final VoidCallback onNext;
  final VoidCallback onBack;

  const _ScriptInputStep({
    required this.script,
    required this.onScriptChanged,
    required this.onNext,
    required this.onBack,
  });

  @override
  State<_ScriptInputStep> createState() => _ScriptInputStepState();
}

class _ScriptInputStepState extends State<_ScriptInputStep> {
  late TextEditingController _controller;
  bool _isGenerating = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.script);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _generateScript() {
    setState(() {
      _isGenerating = true;
    });

    Future.delayed(const Duration(seconds: 2), () {
      final suggestions = [
        "Introducing our revolutionary product that changes everything...",
        "Transform your life with this amazing solution...",
        "Discover the secret to success that everyone's talking about...",
      ];
      final script = suggestions[DateTime.now().millisecond % suggestions.length];
      _controller.text = script;
      widget.onScriptChanged(script);

      setState(() {
        _isGenerating = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final wordCount = _controller.text.trim().split(RegExp(r'\s+')).where((w) => w.isNotEmpty).length;
    final charCount = _controller.text.length;

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Write Your Script',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF111827),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Enter your video script or let AI help you create one',
              style: TextStyle(
                fontSize: 16,
                color: Color(0xFF6B7280),
              ),
            ),
            const SizedBox(height: 20),

            // AI Actions
            Row(
              children: [
                ElevatedButton.icon(
                  onPressed: _isGenerating ? null : _generateScript,
                  icon: Icon(_isGenerating ? Icons.hourglass_empty : Icons.auto_fix_high),
                  label: Text(_isGenerating ? 'Generating...' : 'Generate with AI'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF9333EA),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                OutlinedButton.icon(
                  onPressed: () {
                    _controller.clear();
                    widget.onScriptChanged('');
                  },
                  icon: const Icon(Icons.refresh),
                  label: const Text('Clear'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF6B7280),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Script Input
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE5E7EB), width: 2),
              ),
              child: Column(
                children: [
                  TextField(
                    controller: _controller,
                    onChanged: widget.onScriptChanged,
                    maxLines: 12,
                    decoration: const InputDecoration(
                      hintText: 'Enter your script here... Keep it concise and engaging for short-form video content.',
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.all(16),
                    ),
                    style: const TextStyle(fontSize: 16),
                  ),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: const BoxDecoration(
                      color: Color(0xFFFAFAFA),
                      borderRadius: BorderRadius.vertical(bottom: Radius.circular(16)),
                      border: Border(top: BorderSide(color: Color(0xFFE5E7EB), width: 2)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Text(
                              '$wordCount words',
                              style: const TextStyle(
                                fontSize: 14,
                                color: Color(0xFF6B7280),
                              ),
                            ),
                            const Text(' • ', style: TextStyle(color: Color(0xFFD1D5DB))),
                            Text(
                              '$charCount characters',
                              style: const TextStyle(
                                fontSize: 14,
                                color: Color(0xFF6B7280),
                              ),
                            ),
                          ],
                        ),
                        if (_controller.text.isNotEmpty)
                          TextButton.icon(
                            onPressed: () {
                              Clipboard.setData(ClipboardData(text: _controller.text));
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Copied to clipboard')),
                              );
                            },
                            icon: const Icon(Icons.copy, size: 16),
                            label: const Text('Copy'),
                            style: TextButton.styleFrom(
                              foregroundColor: const Color(0xFF6B7280),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Tips
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFEFF6FF), Color(0xFFFAF5FF)],
                ),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFDDD6FE)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.lightbulb, color: Color(0xFF9333EA), size: 20),
                      SizedBox(width: 8),
                      Text(
                        'Quick Tips:',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF111827),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _buildTip('Keep it under 150 words for best engagement'),
                  _buildTip('Start with a hook to grab attention in the first 3 seconds'),
                  _buildTip('End with a clear call-to-action'),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: widget.onBack,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF6B7280),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      side: const BorderSide(color: Color(0xFFE5E7EB), width: 2),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text(
                      'Back',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: SizedBox(
                    height: 56,
                    child: ElevatedButton(
                      onPressed: _controller.text.trim().isNotEmpty ? widget.onNext : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        foregroundColor: Colors.white,
                        shadowColor: Colors.transparent,
                        disabledBackgroundColor: const Color(0xFFE5E7EB),
                        disabledForegroundColor: const Color(0xFF9CA3AF),
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: _controller.text.trim().isNotEmpty
                          ? Ink(
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [Color(0xFF9333EA), Color(0xFF3B82F6)],
                                ),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Container(
                                alignment: Alignment.center,
                                child: const Text(
                                  'Continue to Voice',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            )
                          : Container(
                              alignment: Alignment.center,
                              child: const Text(
                                'Continue to Voice',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTip(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '✓',
            style: TextStyle(color: Color(0xFF9333EA), fontSize: 16),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF374151),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
class _VoiceSelectionStep extends StatefulWidget {
  final String selectedVoice;
  final Function(String) onVoiceSelected;
  final VoidCallback onGenerate;
  final VoidCallback onBack;

  const _VoiceSelectionStep({
    required this.selectedVoice,
    required this.onVoiceSelected,
    required this.onGenerate,
    required this.onBack,
  });

  @override
  State<_VoiceSelectionStep> createState() => _VoiceSelectionStepState();
}

class _VoiceSelectionStepState extends State<_VoiceSelectionStep> {
  String? _playingVoice;

  void _playPreview(String voiceId) {
    setState(() {
      if (_playingVoice == voiceId) {
        _playingVoice = null;
      } else {
        _playingVoice = voiceId;
      }
    });

    if (_playingVoice != null) {
      Future.delayed(const Duration(seconds: 3), () {
        if (mounted) {
          setState(() {
            _playingVoice = null;
          });
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final voices = [
      {
        'id': 'sarah',
        'name': 'Sarah',
        'description': 'Professional, warm female voice',
        'gender': 'Female',
        'accent': 'American',
        'tags': ['Professional', 'Friendly'],
        'colors': [Color(0xFFEC4899), Color(0xFFF43F5E)],
      },
      {
        'id': 'james',
        'name': 'James',
        'description': 'Deep, authoritative male voice',
        'gender': 'Male',
        'accent': 'British',
        'tags': ['Authoritative', 'Clear'],
        'colors': [Color(0xFF3B82F6), Color(0xFF6366F1)],
      },
      {
        'id': 'maya',
        'name': 'Maya',
        'description': 'Energetic, youthful female voice',
        'gender': 'Female',
        'accent': 'American',
        'tags': ['Energetic', 'Young'],
        'colors': [Color(0xFFF97316), Color(0xFFEF4444)],
      },
      {
        'id': 'david',
        'name': 'David',
        'description': 'Calm, professional male voice',
        'gender': 'Male',
        'accent': 'American',
        'tags': ['Calm', 'Professional'],
        'colors': [Color(0xFF14B8A6), Color(0xFF10B981)],
      },
      {
        'id': 'emma',
        'name': 'Emma',
        'description': 'Sophisticated, elegant female voice',
        'gender': 'Female',
        'accent': 'British',
        'tags': ['Elegant', 'Sophisticated'],
        'colors': [Color(0xFFA855F7), Color(0xFFEC4899)],
      },
      {
        'id': 'alex',
        'name': 'Alex',
        'description': 'Casual, conversational male voice',
        'gender': 'Male',
        'accent': 'Australian',
        'tags': ['Casual', 'Friendly'],
        'colors': [Color(0xFF06B6D4), Color(0xFF3B82F6)],
      },
    ];

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Choose AI Voice',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF111827),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Select the perfect voice for your video',
              style: TextStyle(
                fontSize: 16,
                color: Color(0xFF6B7280),
              ),
            ),
            const SizedBox(height: 20),

            // Voice Cards
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: voices.length,
              itemBuilder: (context, index) {
                final voice = voices[index];
                final isSelected = widget.selectedVoice == voice['id'];
                final isPlaying = _playingVoice == voice['id'];

                return GestureDetector(
                  onTap: () => widget.onVoiceSelected(voice['id'] as String),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: isSelected ? const Color(0xFFFAF5FF) : Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isSelected ? const Color(0xFF9333EA) : const Color(0xFFE5E7EB),
                        width: isSelected ? 2 : 1,
                      ),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: const Color(0xFF9333EA).withOpacity(0.15),
                                blurRadius: 15,
                                offset: const Offset(0, 5),
                              ),
                            ]
                          : [],
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 56,
                              height: 56,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                gradient: LinearGradient(colors: voice['colors'] as List<Color>),
                              ),
                              child: const Icon(
                                Icons.volume_up,
                                color: Colors.white,
                                size: 28,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    voice['name'] as String,
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF111827),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '${voice['gender']} • ${voice['accent']}',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFF6B7280),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              onPressed: () => _playPreview(voice['id'] as String),
                              icon: Icon(isPlaying ? Icons.pause : Icons.play_arrow),
                              style: IconButton.styleFrom(
                                backgroundColor: isPlaying
                                    ? const Color(0xFF9333EA)
                                    : isSelected
                                        ? const Color(0xFFDDD6FE)
                                        : const Color(0xFFF3F4F6),
                                foregroundColor: isPlaying
                                    ? Colors.white
                                    : isSelected
                                        ? const Color(0xFF9333EA)
                                        : const Color(0xFF6B7280),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          voice['description'] as String,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF6B7280),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          children: (voice['tags'] as List<String>)
                              .map(
                                (tag) => Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: isSelected ? const Color(0xFFDDD6FE) : const Color(0xFFF3F4F6),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    tag,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: isSelected ? const Color(0xFF7C3AED) : const Color(0xFF6B7280),
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                        if (isSelected)
                          Positioned(
                            top: 16,
                            right: 16,
                            child: Container(
                              width: 24,
                              height: 24,
                              decoration: const BoxDecoration(
                                color: Color(0xFF9333EA),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.check,
                                color: Colors.white,
                                size: 16,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 24),

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: widget.onBack,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF6B7280),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      side: const BorderSide(color: Color(0xFFE5E7EB), width: 2),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text(
                      'Back',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: SizedBox(
                    height: 56,
                    child: ElevatedButton(
                      onPressed: widget.selectedVoice.isNotEmpty ? widget.onGenerate : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        foregroundColor: Colors.white,
                        shadowColor: Colors.transparent,
                        disabledBackgroundColor: const Color(0xFFE5E7EB),
                        disabledForegroundColor: const Color(0xFF9CA3AF),
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: widget.selectedVoice.isNotEmpty
                          ? Ink(
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [Color(0xFF9333EA), Color(0xFF3B82F6)],
                                ),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Container(
                                alignment: Alignment.center,
                                child: const Text(
                                  'Generate Video',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            )
                          : Container(
                              alignment: Alignment.center,
                              child: const Text(
                                'Generate Video',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
