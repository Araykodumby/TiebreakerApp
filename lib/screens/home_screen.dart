import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'processing_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  final TextEditingController _controller = TextEditingController();
  String _selectedCategory = 'Career';
  final List<String> _categories = ['Career', 'Finance', 'Relationship', 'Health', 'Other'];

  late AnimationController _cursorController;
  late Animation<double> _cursorOpacity;

  @override
  void initState() {
    super.initState();
    _cursorController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: true);
    _cursorOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(_cursorController);
  }

  @override
  void dispose() {
    _controller.dispose();
    _cursorController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const Color bgBase = Color(0xFF0A0A0A);
    const Color limeAccent = Color(0xFFC8FF47);
    const Color textPrimary = Color(0xFFF0F0F0);
    const Color textInactive = Color(0xFF555555);
    const Color textMuted = Color(0xFF444444);
    const Color textPlaceholder = Color(0xFF3A3A3A);

    return Scaffold(
      backgroundColor: bgBase,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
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
                        Text(
                          'COUNTBACK',
                          style: GoogleFonts.syne(
                            fontWeight: FontWeight.w800,
                            fontSize: 14,
                            color: textPrimary,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1C1C1C),
                            border: Border.all(color: const Color(0xFF2A2A2A)),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            'BETA',
                            style: GoogleFonts.dmSans(
                              color: textInactive,
                              fontSize: 8,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    // Hamburger Icon (two lines)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Container(width: 16, height: 2, color: textMuted),
                        const SizedBox(height: 4),
                        Container(width: 10, height: 2, color: textMuted),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              // Eyebrow and Accent
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'DECISION ENGINE',
                      style: GoogleFonts.dmSans(
                        color: limeAccent,
                        fontWeight: FontWeight.w500,
                        fontSize: 9,
                        letterSpacing: 1.26, // 0.14em
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      width: 24,
                      height: 2,
                      decoration: BoxDecoration(
                        color: limeAccent,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'What decision are you struggling with?',
                      style: GoogleFonts.syne(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: textPrimary,
                        height: 1.25,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Pick a category or type your own below',
                      style: GoogleFonts.dmSans(
                        fontSize: 11,
                        fontWeight: FontWeight.w400,
                        color: textInactive,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              // Category row
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  'CATEGORY',
                  style: GoogleFonts.dmSans(
                    color: textMuted,
                    fontSize: 8,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.8, // 0.1em
                  ),
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 32,
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  scrollDirection: Axis.horizontal,
                  itemCount: _categories.length,
                  itemBuilder: (context, index) {
                    final cat = _categories[index];
                    final isSelected = _selectedCategory == cat;
                    return Padding(
                      padding: const EdgeInsets.only(right: 5),
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedCategory = cat),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: isSelected ? const Color(0xFF141A00) : const Color(0xFF141414),
                            border: Border.all(color: isSelected ? limeAccent : const Color(0xFF252525)),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            cat,
                            style: GoogleFonts.dmSans(
                              color: isSelected ? limeAccent : const Color(0xFF777777),
                              fontSize: 9,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),
              // Input
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF111111),
                    border: Border.all(color: const Color(0xFF222222)),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: TextField(
                    controller: _controller,
                    maxLines: 3,
                    style: GoogleFonts.dmSans(color: textPrimary, fontSize: 10),
                    cursorColor: limeAccent,
                    cursorWidth: 1,
                    cursorHeight: 11,
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.all(13),
                      hintText: 'e.g. Should I quit my job?',
                      hintStyle: GoogleFonts.dmSans(color: textPlaceholder, fontSize: 10),
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // CTA
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: _PressableButton(
                  onPressed: () {
                    if (_controller.text.isNotEmpty) {
                      Navigator.push(
                        context,
                        PageRouteBuilder(
                          pageBuilder: (context, animation, secondaryAnimation) => ProcessingScreen(decision: _controller.text),
                          transitionsBuilder: (context, animation, secondaryAnimation, child) {
                            const begin = Offset(0.0, 1.0);
                            const end = Offset.zero;
                            const curve = Curves.easeInOut;
                            var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
                            return SlideTransition(position: animation.drive(tween), child: child);
                          },
                          transitionDuration: const Duration(milliseconds: 300),
                        ),
                      );
                    }
                  },
                  label: 'HELP ME DECIDE →',
                  backgroundColor: limeAccent,
                  textColor: bgBase,
                ),
              ),
              const SizedBox(height: 14),
              // Footer note
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 5,
                    height: 5,
                    decoration: const BoxDecoration(color: limeAccent, shape: BoxShape.circle),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'Takes about 2 minutes',
                    style: GoogleFonts.dmSans(color: textPlaceholder, fontSize: 8),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Divider(color: Color(0xFF161616), height: 1),
              ),
              const SizedBox(height: 14),
              // Stats
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildStat('12k+', 'Decisions made'),
                    _buildStat('94%', 'Felt more clarity'),
                    _buildStat('2min', 'Avg time'),
                  ],
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStat(String val, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(val, style: GoogleFonts.syne(fontWeight: FontWeight.w700, fontSize: 14, color: const Color(0xFFF0F0F0))),
        Text(label, style: GoogleFonts.dmSans(color: const Color(0xFF444444), fontSize: 7)),
      ],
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
      child: AnimatedTransformScale(
        scale: _scale,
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
              letterSpacing: 0.5, // 0.05em
            ),
          ),
        ),
      ),
    );
  }
}

class AnimatedTransformScale extends StatelessWidget {
  final double scale;
  final Widget child;

  const AnimatedTransformScale({super.key, required this.scale, required this.child});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 100),
      curve: Curves.easeInOut,
      transform: Matrix4.identity()..scale(scale),
      transformAlignment: Alignment.center,
      child: child,
    );
  }
}
