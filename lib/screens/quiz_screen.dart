// lib/screens/quiz_screen.dart
import 'package:flutter/material.dart';
import '../theme.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentQuestion = 0;
  int? _selectedAnswer;
  int _score = 0;
  bool _answered = false;
  bool _finished = false;

  final List<Map<String, dynamic>> _questions = [
    {
      'question': 'What does ATM stand for?',
      'options': [
        'Automatic Teller Machine',
        'Account Transfer Machine',
        'Automated Transaction Method',
        'Access To Money'
      ],
      'correct': 0,
    },
    {
      'question': 'What is the main purpose of an emergency fund?',
      'options': [
        'To buy a new car',
        'To cover unexpected expenses',
        'To invest in crypto',
        'To go on vacation'
      ],
      'correct': 1,
    },
  ];

  @override
  Widget build(BuildContext context) {
    if (_finished) return _buildResults();
    final q = _questions[_currentQuestion];

    return Scaffold(
      appBar: AppBar(title: const Text('Finance Quiz'), automaticallyImplyLeading: false),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [AppTheme.primary, Color(0xFF1A3A60)]),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [BoxShadow(color: AppTheme.primary.withOpacity(0.2), blurRadius: 15, offset: const Offset(0, 5))],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Current Score', style: TextStyle(color: Colors.white60, fontSize: 13)),
                        const SizedBox(height: 4),
                        Text('$_score / ${_questions.length}', style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: Colors.white12, borderRadius: BorderRadius.circular(16)),
                    child: const Icon(Icons.emoji_events_rounded, color: Colors.amber, size: 48),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            Text('Question ${_currentQuestion + 1}', style: const TextStyle(color: AppTheme.accentAlt, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(q['question'], style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppTheme.textDark)),
            const SizedBox(height: 28),
            ...List.generate(q['options'].length, (i) => _buildOption(i, q['options'][i])),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _answered ? _next : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _answered ? AppTheme.primary : Colors.grey.shade200,
                  foregroundColor: _answered ? Colors.white : Colors.grey,
                ),
                child: Text(_currentQuestion == _questions.length - 1 ? 'Finish Quiz' : 'Next Question'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOption(int index, String text) {
    bool isSelected = _selectedAnswer == index;
    return GestureDetector(
      onTap: () {
        if (!_answered) {
          setState(() {
            _selectedAnswer = index;
            _answered = true;
            if (index == _questions[_currentQuestion]['correct']) _score++;
          });
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.primary.withOpacity(0.04) : Colors.white,
          border: Border.all(color: isSelected ? AppTheme.primary : Colors.grey.shade200, width: isSelected ? 1.5 : 1),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: isSelected ? AppTheme.primary : Colors.grey.shade300, width: 2),
                color: isSelected ? AppTheme.primary : Colors.transparent,
              ),
              child: isSelected ? const Icon(Icons.check, size: 16, color: Colors.white) : null,
            ),
            const SizedBox(width: 14),
            Expanded(child: Text(text, style: TextStyle(fontSize: 15, fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal, color: AppTheme.textDark))),
          ],
        ),
      ),
    );
  }

  void _next() {
    if (_currentQuestion < _questions.length - 1) {
      setState(() {
        _currentQuestion++;
        _selectedAnswer = null;
        _answered = false;
      });
    } else {
      setState(() => _finished = true);
    }
  }

  Widget _buildResults() {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.stars_rounded, color: Colors.amber, size: 100),
              const SizedBox(height: 24),
              const Text('Quiz Completed!', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppTheme.textDark)),
              const SizedBox(height: 8),
              Text('You scored $_score out of ${_questions.length}', style: const TextStyle(fontSize: 18, color: AppTheme.textMid)),
              const SizedBox(height: 48),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text('Return to Home')),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
