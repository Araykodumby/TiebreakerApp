import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/decision_service.dart';

class ResultsScreen extends StatefulWidget {
  const ResultsScreen({super.key});

  @override
  State<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends State<ResultsScreen> {
  @override
  Widget build(BuildContext context) {
    final ds = Provider.of<DecisionService>(context);
    final result = ds.currentResult;

    // Design System Colors
    const Color bgBase = Color(0xFF0A0A0A);
    const Color cardBg = Color(0xFF111111);
    const Color limeAccent = Color(0xFFC8FF47);
    const Color dangerAccent = Color(0xFFFF6B6B);
    const Color borderColor = Color(0xFF1E1E1E);
    const Color textPrimary = Color(0xFFF0F0F0);
    const Color textSecondary = Color(0xFF999999);
    const Color textInactive = Color(0xFF555555);
    const Color textMuted = Color(0xFF444444);
    const Color footerText = Color(0xFF333333);

    return Scaffold(
      backgroundColor: bgBase,
      body: SafeArea(
        child: Column(
          children: [
            // Status Bar Simulation
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('9:41', style: GoogleFonts.dmSans(color: textMuted, fontSize: 12, fontWeight: FontWeight.w500)),
                  const Icon(Icons.signal_cellular_alt, color: textMuted, size: 12),
                ],
              ),
            ),
            // Nav Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            color: const Color(0xFF141A00),
                            border: Border.all(color: limeAccent),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Icon(Icons.chevron_left, color: limeAccent, size: 14),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'YOUR RESULT',
                        style: GoogleFonts.syne(
                          fontWeight: FontWeight.w800,
                          fontSize: 12,
                          color: textPrimary,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                    decoration: BoxDecoration(
                      color: const Color(0xFF141A00),
                      border: Border.all(color: limeAccent),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Career',
                      style: GoogleFonts.dmSans(
                        color: limeAccent,
                        fontSize: 8,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    Text(
                      'CLARITY SCORE',
                      style: GoogleFonts.dmSans(
                        fontWeight: FontWeight.w500,
                        fontSize: 9,
                        color: limeAccent,
                        letterSpacing: 1.26, // 0.14em
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        TweenAnimationBuilder<int>(
                          tween: IntTween(begin: 0, end: 78),
                          duration: const Duration(milliseconds: 800),
                          curve: Curves.easeOut,
                          builder: (context, value, child) {
                            return Text(
                              '$value',
                              style: GoogleFonts.syne(
                                fontSize: 36,
                                fontWeight: FontWeight.w800,
                                color: limeAccent,
                              ),
                            );
                          },
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '/100',
                          style: GoogleFonts.dmSans(
                            fontSize: 11,
                            fontWeight: FontWeight.w400,
                            color: textMuted,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          'Lean yes',
                          style: GoogleFonts.dmSans(
                            fontSize: 9,
                            fontWeight: FontWeight.w400,
                            color: textInactive,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    _buildResultCard(
                      tag: 'TOP REASON TO GO',
                      tagColor: limeAccent,
                      content: 'The alignment with your core values provides long-term fulfillment and reduces daily friction.',
                      score: 0.82,
                      fillColor: limeAccent,
                    ),
                    const SizedBox(height: 12),
                    _buildResultCard(
                      tag: 'TOP REASON TO STAY',
                      tagColor: dangerAccent,
                      content: 'The current stability is difficult to replicate in the short term, leading to potential stress.',
                      score: 0.55,
                      fillColor: dangerAccent,
                    ),
                    const SizedBox(height: 24),
                    _PressableButton(
                      onPressed: () {},
                      label: 'EXPLORE IN DEPTH →',
                      backgroundColor: limeAccent,
                      textColor: bgBase,
                    ),
                    const SizedBox(height: 16),
                    Center(
                      child: GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Text(
                          'Restart with a new decision',
                          style: GoogleFonts.dmSans(
                            fontSize: 8,
                            fontWeight: FontWeight.w400,
                            color: footerText,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResultCard({
    required String tag,
    required Color tagColor,
    required String content,
    required double score,
    required Color fillColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF111111),
        border: Border.all(color: const Color(0xFF1E1E1E)),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            tag,
            style: GoogleFonts.dmSans(
              fontWeight: FontWeight.w500,
              fontSize: 8,
              color: tagColor,
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            content,
            style: GoogleFonts.dmSans(
              fontSize: 10,
              fontWeight: FontWeight.w400,
              color: const Color(0xFF999999),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A1A1A),
                    borderRadius: BorderRadius.circular(2),
                  ),
                  child: TweenAnimationBuilder<double>(
                    tween: Tween<double>(begin: 0, end: score),
                    duration: const Duration(milliseconds: 600),
                    curve: Curves.easeOut,
                    builder: (context, value, child) {
                      return FractionallySizedBox(
                        alignment: Alignment.centerLeft,
                        widthFactor: value,
                        child: Container(
                          decoration: BoxDecoration(
                            color: fillColor,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                '${(score * 100).toInt()}%',
                style: GoogleFonts.syne(
                  fontWeight: FontWeight.w700,
                  fontSize: 9,
                  color: fillColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PressableButton extends StatefulWidget {
  final VoidCallback onPressed;
  final String label;
  final Color backgroundColor;
  final Color textColor;

  const _PressableButton({
    required this.onPressed,
    required this.label,
    required this.backgroundColor,
    required this.textColor,
  });

  @override
  State<_PressableButton> createState() => _PressableButtonState();
}

class _PressableButtonState extends State<_PressableButton> {
  double _scale = 1.0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _scale = 0.97),
      onTapUp: (_) {
        setState(() => _scale = 1.0);
        widget.onPressed();
      },
      onTapCancel: () => setState(() => _scale = 1.0),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeInOut,
        transform: Matrix4.identity()..scale(_scale),
        transformAlignment: Alignment.center,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(11),
          decoration: BoxDecoration(
            color: widget.backgroundColor,
            borderRadius: BorderRadius.circular(12),
          ),
          alignment: Alignment.center,
          child: Text(
            widget.label,
            style: GoogleFonts.syne(
              color: widget.textColor,
              fontWeight: FontWeight.w700,
              fontSize: 10,
              letterSpacing: 0.5,
            ),
          ),
        ),
      ),
    );
  }
}
