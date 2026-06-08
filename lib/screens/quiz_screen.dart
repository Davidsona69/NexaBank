// lib/screens/quiz_screen.dart
import 'package:flutter/material.dart';
import '../theme.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen>
    with SingleTickerProviderStateMixin {
  int _currentQuestion = 0;
  int? _selectedAnswer;
  int _score = 0;
  bool _answered = false;
  bool _finished = false;
  late AnimationController _progressController;

  final List<Map<String, dynamic>> _questions = [
    {
      'question': 'What does "APR" stand for in banking?',
      'options': [
        'Annual Percentage Rate',
        'Applied Payment Return',
        'Approved Principal Rate',
        'Annual Principal Ratio'
      ],
      'correct': 0,
      'explanation': 'APR is the yearly cost of borrowing money, expressed as a percentage.',
    },
    {
      'question': 'Which of the following is NOT a benefit of a savings account?',
      'options': [
        'Earning interest on deposits',
        'FDIC insurance protection',
        'High liquidity of funds',
        'Unlimited check-writing privileges'
      ],
      'correct': 3,
      'explanation': 'Savings accounts typically have limited transaction capabilities, not unlimited check-writing.',
    },
    {
      'question': 'What is "compound interest"?',
      'options': [
        'Interest paid only on the initial principal',
        'Interest calculated on principal plus previously earned interest',
        'A fixed interest rate that never changes',
        'Interest paid twice a year'
      ],
      'correct': 1,
      'explanation': 'Compound interest earns returns on both your original investment and the interest already accumulated.',
    },
    {
      'question': 'What is a "credit score" used for?',
      'options': [
        'To track your savings goals',
        'To assess your creditworthiness to lenders',
        'To calculate your account balance',
        'To determine your tax bracket'
      ],
      'correct': 1,
      'explanation': 'Credit scores help lenders evaluate the risk of lending money to a borrower.',
    },
    {
      'question': 'What is the main purpose of an emergency fund?',
      'options': [
        'To invest in the stock market',
        'To pay for planned vacations',
        'To cover unexpected expenses without going into debt',
        'To save for retirement'
      ],
      'correct': 2,
      'explanation': 'An emergency fund provides a financial safety net for unexpected situations like job loss or medical bills.',
    },
    {
      'question': 'What does "diversification" mean in investing?',
      'options': [
        'Putting all money into one high-performing stock',
        'Spreading investments across different assets to reduce risk',
        'Only investing in government bonds',
        'Withdrawing money frequently from investments'
      ],
      'correct': 1,
      'explanation': 'Diversification reduces risk by spreading investments so a loss in one area won\'t devastate your portfolio.',
    },
    {
      'question': 'What is a "debit card" linked to?',
      'options': [
        'A line of credit',
        'A loan account',
        'Your checking or savings account',
        'An investment portfolio'
      ],
      'correct': 2,
      'explanation': 'A debit card directly accesses funds in your bank account when you make a purchase.',
    },
    {
      'question': 'The "50/30/20 rule" in budgeting suggests spending 50% on:',
      'options': [
        'Wants and entertainment',
        'Savings and investments',
        'Debt repayment',
        'Needs and essentials'
      ],
      'correct': 3,
      'explanation': 'The 50/30/20 rule allocates 50% to needs, 30% to wants, and 20% to savings/debt.',
    },
    {
      'question': 'What is inflation?',
      'options': [
        'A rise in the general price level over time',
        'An increase in your bank balance',
        'A decrease in interest rates',
        'The cost of borrowing money'
      ],
      'correct': 0,
      'explanation': 'Inflation is the rate at which the general price level of goods and services rises over time.',
    },
    {
      'question': 'Which institution is responsible for monetary policy in Cameroon?',
      'options': [
        'The Ministry of Finance',
        'The World Bank',
        'BEAC (Bank of Central African States)',
        'The African Development Bank'
      ],
      'correct': 2,
      'explanation': 'The BEAC (Banque des États de l\'Afrique Centrale) manages monetary policy for the CEMAC zone including Cameroon.',
    },
  ];

  @override
  void initState() {
    super.initState();
    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
      value: 1 / _questions.length,
    );
  }

  @override
  void dispose() {
    _progressController.dispose();
    super.dispose();
  }

  void _selectAnswer(int index) {
    if (_answered) return;
    setState(() {
      _selectedAnswer = index;
      _answered = true;
      if (index == _questions[_currentQuestion]['correct']) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentQuestion < _questions.length - 1) {
      setState(() {
        _currentQuestion++;
        _selectedAnswer = null;
        _answered = false;
        _progressController.animateTo(
          (_currentQuestion + 1) / _questions.length,
        );
      });
    } else {
      setState(() => _finished = true);
    }
  }

  void _restart() {
    setState(() {
      _currentQuestion = 0;
      _selectedAnswer = null;
      _score = 0;
      _answered = false;
      _finished = false;
      _progressController.animateTo(1 / _questions.length);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_finished) return _buildResults();
    final q = _questions[_currentQuestion];

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Finance Quiz',
                    style: Theme.of(context).textTheme.headlineMedium),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppTheme.accentAlt.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${_currentQuestion + 1} / ${_questions.length}',
                    style: const TextStyle(
                        color: AppTheme.accentAlt,
                        fontWeight: FontWeight.w700,
                        fontSize: 13),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Progress bar
            AnimatedBuilder(
              animation: _progressController,
              builder: (_, __) => LinearProgressIndicator(
                value: _progressController.value,
                backgroundColor: Colors.grey.shade200,
                color: AppTheme.accentAlt,
                minHeight: 6,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Score: $_score/${_questions.length}',
              style: const TextStyle(
                  fontSize: 12,
                  color: AppTheme.textMid,
                  fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 28),

            // Question card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: AppTheme.primary,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppTheme.accent.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'Q${_currentQuestion + 1}',
                      style: const TextStyle(
                          color: AppTheme.accent,
                          fontSize: 12,
                          fontWeight: FontWeight.w700),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    q['question'],
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        height: 1.4),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Options
            Expanded(
              child: ListView.separated(
                itemCount: (q['options'] as List).length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (_, i) => _OptionTile(
                  label: _optionLabel(i),
                  text: q['options'][i],
                  selected: _selectedAnswer == i,
                  correct: _answered && i == q['correct'],
                  wrong: _answered && _selectedAnswer == i && i != q['correct'],
                  onTap: () => _selectAnswer(i),
                ),
              ),
            ),

            // Explanation + Next
            if (_answered) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: _selectedAnswer == q['correct']
                      ? AppTheme.success.withOpacity(0.1)
                      : AppTheme.danger.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: _selectedAnswer == q['correct']
                        ? AppTheme.success.withOpacity(0.3)
                        : AppTheme.danger.withOpacity(0.3),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      _selectedAnswer == q['correct']
                          ? Icons.check_circle_rounded
                          : Icons.cancel_rounded,
                      color: _selectedAnswer == q['correct']
                          ? AppTheme.success
                          : AppTheme.danger,
                      size: 18,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        q['explanation'],
                        style: const TextStyle(fontSize: 13, height: 1.4),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _nextQuestion,
                  child: Text(_currentQuestion == _questions.length - 1
                      ? 'See Results'
                      : 'Next Question'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildResults() {
    final percent = (_score / _questions.length * 100).round();
    String grade;
    Color gradeColor;
    String message;

    if (percent >= 80) {
      grade = 'Excellent!';
      gradeColor = AppTheme.success;
      message = 'You have great financial knowledge. Keep it up!';
    } else if (percent >= 60) {
      grade = 'Good Job!';
      gradeColor = AppTheme.accentAlt;
      message = 'Solid knowledge! A bit more studying and you\'ll ace it.';
    } else {
      grade = 'Keep Learning';
      gradeColor = AppTheme.danger;
      message = 'Don\'t worry — every expert was once a beginner. Try again!';
    }

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 110,
              height: 110,
              decoration: BoxDecoration(
                color: gradeColor.withOpacity(0.12),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  '$percent%',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: gradeColor,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(grade,
                style: Theme.of(context)
                    .textTheme
                    .headlineMedium!
                    .copyWith(color: gradeColor)),
            const SizedBox(height: 10),
            Text('$_score out of ${_questions.length} correct',
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            Text(
              message,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _restart,
                icon: const Icon(Icons.refresh_rounded),
                label: const Text('Try Again'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _optionLabel(int i) => ['A', 'B', 'C', 'D'][i];
}

class _OptionTile extends StatelessWidget {
  final String label;
  final String text;
  final bool selected;
  final bool correct;
  final bool wrong;
  final VoidCallback onTap;

  const _OptionTile({
    required this.label,
    required this.text,
    required this.selected,
    required this.correct,
    required this.wrong,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color bg = Colors.white;
    Color border = Colors.grey.shade200;
    Color labelBg = AppTheme.primary.withOpacity(0.08);
    Color labelColor = AppTheme.primary;

    if (correct) {
      bg = AppTheme.success.withOpacity(0.08);
      border = AppTheme.success;
      labelBg = AppTheme.success;
      labelColor = Colors.white;
    } else if (wrong) {
      bg = AppTheme.danger.withOpacity(0.08);
      border = AppTheme.danger;
      labelBg = AppTheme.danger;
      labelColor = Colors.white;
    } else if (selected) {
      bg = AppTheme.accentAlt.withOpacity(0.06);
      border = AppTheme.accentAlt;
      labelBg = AppTheme.accentAlt;
      labelColor = Colors.white;
    }

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: border, width: 1.5),
        ),
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: labelBg,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(label,
                    style: TextStyle(
                        color: labelColor,
                        fontWeight: FontWeight.w700,
                        fontSize: 13)),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(text,
                  style: const TextStyle(fontSize: 14, height: 1.3)),
            ),
            if (correct)
              const Icon(Icons.check_circle_rounded,
                  color: AppTheme.success, size: 20)
            else if (wrong)
              const Icon(Icons.cancel_rounded, color: AppTheme.danger, size: 20),
          ],
        ),
      ),
    );
  }
}
