import 'package:flutter/material.dart';

void main() {
  runApp(const SuggestedImprovementsApp());
}

class SuggestedImprovementsApp extends StatelessWidget {
  const SuggestedImprovementsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Suggested Improvements',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: const Color(0xFFF3F4F6), // neutral-100
        textTheme: const TextTheme(
          headlineSmall: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 22,
            height: 1.3,
            color: Color(0xFF111827),
          ),
          bodyMedium: TextStyle(
            fontSize: 14,
            height: 1.5,
            color: Color(0xFF111827),
          ),
          labelMedium: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            height: 1.2,
          ),
        ),
      ),
      home: const Scaffold(
        body: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(24),
            child: _SuggestedImprovementsCard(),
          ),
        ),
      ),
    );
  }
}

class _SuggestedImprovementsCard extends StatelessWidget {
  const _SuggestedImprovementsCard();

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 760),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE5E7EB)), // neutral-200
          boxShadow: const [
            BoxShadow(
              blurRadius: 24,
              spreadRadius: -4,
              offset: Offset(0, 12),
              color: Color(0x1A000000),
            ),
            BoxShadow(
              blurRadius: 6,
              spreadRadius: -2,
              offset: Offset(0, 2),
              color: Color(0x14000000),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Text('Suggested Improvements', style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 6),
              Text(
                'Here are some ways to make your text better',
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: const Color(0xFF6B7280)),
              ),
              const SizedBox(height: 16),

              // Tag row
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 8,
                runSpacing: 8,
                children: const [
                  _Badge(icon: Icons.check_circle, label: 'grammar', color: Color(0xFF0EA5E9)),
                ],
              ),

              const SizedBox(height: 14),
              // First suggestion group
              const _SuggestionGroup(
                toneColor: Color(0xFFEF4444),
                titleOriginal: 'Original:',
                bodyOriginal: 'I am very interested for this position',
                titleImproved: 'Improved:',
                bodyImproved: 'I am very interested in this position',
                titleWhy: 'Why:',
                bodyWhy:
                    "Use 'interested in' not 'interested for' when expressing interest in something",
              ),

              const SizedBox(height: 16),

              // Second tag row
              const Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 8,
                runSpacing: 8,
                children: [
                  _Badge(icon: Icons.lightbulb, label: 'clarity', color: Color(0xFF60A5FA)),
                ],
              ),

              const SizedBox(height: 14),
              // Second suggestion group
              const _SuggestionGroup(
                toneColor: Color(0xFF3B82F6), // base for Why (blue) accents; red/green baked per box
                titleOriginal: 'Original:',
                bodyOriginal: 'I have done many projects',
                titleImproved: 'Improved:',
                bodyImproved: 'I have completed several software development projects',
                titleWhy: 'Why:',
                bodyWhy:
                    'Be more specific about the type and number of projects to provide clearer information',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  const _Badge({required this.icon, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18, color: const Color(0xFF10B981)), // green-500 check / yellow bulb tint
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFFEFF6FF), // light blue bg
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: const Color(0xFFBFDBFE)),
          ),
          child: Text(
            label,
            style: Theme.of(context).textTheme.labelMedium!.copyWith(
                  color: const Color(0xFF2563EB),
                  letterSpacing: 0.2,
                ),
          ),
        ),
      ],
    );
  }
}

class _SuggestionGroup extends StatelessWidget {
  final Color toneColor; // base hue used for emphasis labels (only for Why header accent)
  final String titleOriginal;
  final String bodyOriginal;
  final String titleImproved;
  final String bodyImproved;
  final String titleWhy;
  final String bodyWhy;

  const _SuggestionGroup({
    required this.toneColor,
    required this.titleOriginal,
    required this.bodyOriginal,
    required this.titleImproved,
    required this.bodyImproved,
    required this.titleWhy,
    required this.bodyWhy,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ORIGINAL (red)
        _EmphasisBlock(
          borderColor: const Color(0xFFFECACA),
          bgColor: const Color(0xFFFFF1F2),
          titleColor: const Color(0xFFEF4444),
          title: titleOriginal,
          body: bodyOriginal,
        ),
        const SizedBox(height: 12),
        // IMPROVED (green)
        _EmphasisBlock(
          borderColor: const Color(0xFFBBF7D0),
          bgColor: const Color(0xFFF0FDF4),
          titleColor: const Color(0xFF22C55E),
          title: titleImproved,
          body: bodyImproved,
        ),
        const SizedBox(height: 12),
        // WHY (blue)
        _EmphasisBlock(
          borderColor: const Color(0xFFBFDBFE),
          bgColor: const Color(0xFFEFF6FF),
          titleColor: const Color(0xFF2563EB),
          title: titleWhy,
          body: bodyWhy,
        ),
      ],
    );
  }
}

class _EmphasisBlock extends StatelessWidget {
  final String title;
  final String body;
  final Color titleColor;
  final Color bgColor;
  final Color borderColor;

  const _EmphasisBlock({
    required this.title,
    required this.body,
    required this.titleColor,
    required this.bgColor,
    required this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor),
      ),
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.labelMedium!.copyWith(
                  color: titleColor,
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 6),
          Text(
            body,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
