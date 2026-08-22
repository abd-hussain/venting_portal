import 'package:flutter/material.dart';
import 'package:venting_portal/domain/entities/portal_user.dart';
import 'package:venting_portal/theme/app_colors.dart';

class RiskSignal {
  const RiskSignal({
    required this.label,
    required this.severity,
    this.detail,
  });

  final String label;
  final RiskSeverity severity;
  final String? detail;
}

enum RiskSeverity { info, watch, high }

/// Builds dossier risk chips from data already available on [UserDossier].
List<RiskSignal> buildDossierRiskSignals(UserDossier dossier) {
  final signals = <RiskSignal>[];
  final actions = dossier.moderationActions;
  final bans = actions.where((a) => a.action.toLowerCase().contains('ban'));
  final suspends = actions.where(
    (a) => a.action.toLowerCase().contains('suspend'),
  );
  final forceLogouts = actions.where(
    (a) =>
        a.action.toLowerCase().contains('force') ||
        a.action.toLowerCase().contains('logout'),
  );
  final warns = actions.where((a) => a.action.toLowerCase().contains('warn'));

  if (!dossier.isActive || dossier.asUser.isSuspended) {
    signals.add(
      const RiskSignal(
        label: 'Account restricted',
        severity: RiskSeverity.high,
        detail: 'Inactive or currently suspended',
      ),
    );
  }
  if (bans.isNotEmpty) {
    signals.add(
      RiskSignal(
        label: 'Prior bans (${bans.length})',
        severity: RiskSeverity.high,
        detail: bans.first.reason,
      ),
    );
  }
  if (suspends.isNotEmpty) {
    signals.add(
      RiskSignal(
        label: 'Prior suspensions (${suspends.length})',
        severity: RiskSeverity.watch,
        detail: suspends.first.reason,
      ),
    );
  }
  if (forceLogouts.isNotEmpty) {
    signals.add(
      RiskSignal(
        label: 'Force logouts (${forceLogouts.length})',
        severity: RiskSeverity.watch,
        detail: 'Device / session revoke history',
      ),
    );
  }
  if (warns.isNotEmpty) {
    signals.add(
      RiskSignal(
        label: 'Warnings (${warns.length})',
        severity: RiskSeverity.info,
        detail: warns.first.reason,
      ),
    );
  }
  if (dossier.refreshTokenCount > 8) {
    signals.add(
      RiskSignal(
        label: 'Many active sessions (${dossier.refreshTokenCount})',
        severity: RiskSeverity.watch,
        detail: 'Unusual number of refresh tokens',
      ),
    );
  }
  if (dossier.sessionCount == 0 && dossier.registrationComplete) {
    signals.add(
      const RiskSignal(
        label: 'No completed sessions',
        severity: RiskSeverity.info,
        detail: 'Registered but never completed a session',
      ),
    );
  }
  if (signals.isEmpty) {
    signals.add(
      const RiskSignal(
        label: 'No elevated signals',
        severity: RiskSeverity.info,
        detail: 'No moderation history flags from dossier data',
      ),
    );
  }
  return signals;
}

class RiskSignalsStrip extends StatelessWidget {
  const RiskSignalsStrip({required this.signals, super.key});

  final List<RiskSignal> signals;

  Color _color(RiskSeverity severity) {
    return switch (severity) {
      RiskSeverity.high => AppColors.error,
      RiskSeverity.watch => AppColors.primaryDark,
      RiskSeverity.info => AppColors.textSecondary,
    };
  }

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.primarySoft.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Risk signals',
              style: Theme.of(
                context,
              ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final signal in signals)
                  Tooltip(
                    message: signal.detail ?? signal.label,
                    child: Chip(
                      avatar: Icon(
                        switch (signal.severity) {
                          RiskSeverity.high => Icons.warning_amber_rounded,
                          RiskSeverity.watch => Icons.visibility_outlined,
                          RiskSeverity.info => Icons.info_outline,
                        },
                        size: 16,
                        color: _color(signal.severity),
                      ),
                      label: Text(signal.label),
                      side: BorderSide(
                        color: _color(signal.severity).withValues(alpha: 0.35),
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
