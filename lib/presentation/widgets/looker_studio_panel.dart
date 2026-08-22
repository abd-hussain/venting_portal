import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:venting_portal/presentation/widgets/looker_embed_stub.dart'
    if (dart.library.html) 'package:venting_portal/presentation/widgets/looker_embed_web.dart';
import 'package:venting_portal/theme/app_colors.dart';

/// Embeds a Looker Studio / GA report when [embedUrl] is set; otherwise shows setup help.
class LookerStudioPanel extends StatelessWidget {
  const LookerStudioPanel({
    required this.embedUrl,
    required this.measurementId,
    super.key,
  });

  final String embedUrl;
  final String measurementId;

  @override
  Widget build(BuildContext context) {
    final url = embedUrl.trim();
    final hasEmbed = url.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Looker Studio / GA embed',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        Text(
          hasEmbed
              ? 'Live dashboard from app config key looker_studio_url (or A97 looker_studio_url).'
              : 'Set app config key looker_studio_url to a Looker Studio embed URL to show the report here. Meanwhile verify §9.4 events in GA4 DebugView.',
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
        ),
        const SizedBox(height: 12),
        if (hasEmbed)
          SizedBox(
            height: 480,
            child: DecoratedBox(
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.border),
                borderRadius: BorderRadius.circular(8),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: kIsWeb
                    ? LookerIFrame(url: url)
                    : Center(
                        child: SelectableText(
                          url,
                          style: const TextStyle(fontFamily: 'monospace'),
                        ),
                      ),
              ),
            ),
          )
        else
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surface,
              border: Border.all(color: AppColors.border),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Verify portal events in DebugView',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 8),
                Text(
                  '1. Chrome → install Google Analytics Debugger (or enable debug_mode)\n'
                  '2. Open GA4 → Admin → DebugView\n'
                  '3. Trigger: login, approve/reject review, payout decide, moderate, config update, broadcast\n'
                  '4. Confirm events: admin_login, review_approve/reject, payout_decide, user_moderate, config_update, broadcast_sent'
                  '${measurementId.isNotEmpty ? '\n\nMeasurement ID: $measurementId' : ''}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
