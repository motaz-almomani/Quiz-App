import 'package:flutter/material.dart';

class AnswerOption extends StatelessWidget {
  final String text;
  final bool isSelected;
  final bool isCorrect;
  final bool showFeedback;
  final VoidCallback onTap;

  const AnswerOption({
    super.key,
    required this.text,
    required this.isSelected,
    required this.isCorrect,
    required this.showFeedback,
    required this.onTap,
  });

  Color _borderColor(BuildContext context) {
    if (!showFeedback) {
      return isSelected
          ? Theme.of(context).colorScheme.primary
          : Colors.grey.shade300;
    }
    if (isCorrect) return Colors.green;
    if (isSelected && !isCorrect) return Colors.red;
    return Colors.grey.shade300;
  }

  Color _bgColor(BuildContext context) {
    if (!showFeedback) return Colors.white;
    if (isCorrect) return Colors.green.withOpacity(0.08);
    if (isSelected && !isCorrect) return Colors.red.withOpacity(0.08);
    return Colors.white;
  }

  IconData? _icon() {
    if (!showFeedback) return null;
    if (isCorrect) return Icons.check_circle;
    if (isSelected && !isCorrect) return Icons.cancel;
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final icon = _icon();

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(
            color: _bgColor(context),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: _borderColor(context), width: 1.6),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  text,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),
              if (icon != null) ...[
                const SizedBox(width: 10),
                Icon(icon, size: 20, color: _borderColor(context)),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
