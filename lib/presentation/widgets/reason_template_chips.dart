import 'package:flutter/material.dart';
import 'package:venting_portal/theme/app_colors.dart';

/// Chip row that inserts a canned reason into a text controller.
class ReasonTemplateChips extends StatelessWidget {
  const ReasonTemplateChips({
    required this.templates,
    required this.controller,
    super.key,
  });

  final List<String> templates;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    if (templates.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Templates',
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final template in templates)
              ActionChip(
                label: Text(template, style: const TextStyle(fontSize: 12)),
                onPressed: () {
                  final current = controller.text.trim();
                  if (current.isEmpty) {
                    controller.text = template;
                  } else if (!current.contains(template)) {
                    controller.text = '$current\n$template';
                  }
                  controller.selection = TextSelection.collapsed(
                    offset: controller.text.length,
                  );
                },
              ),
          ],
        ),
        const SizedBox(height: 12),
      ],
    );
  }
}
