import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:venting_portal/di/di_container.dart';
import 'package:venting_portal/domain/entities/cms_banner.dart';
import 'package:venting_portal/domain/enums/admin_permissions.dart';
import 'package:venting_portal/domain/enums/banner_placement.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/services/session_service.dart';
import 'package:venting_portal/presentation/cms/banners/bloc/cms_banners_bloc.dart';
import 'package:venting_portal/presentation/cms/banners/bloc/cms_banners_event.dart';
import 'package:venting_portal/presentation/cms/banners/bloc/cms_banners_state.dart';
import 'package:venting_portal/presentation/cms/banners/widgets/cms_banner_dialog.dart';
import 'package:venting_portal/theme/app_colors.dart';

String _formatDate(DateTime? value) {
  if (value == null) {
    return '—';
  }
  final local = value.toLocal();
  final y = local.year.toString().padLeft(4, '0');
  final m = local.month.toString().padLeft(2, '0');
  final d = local.day.toString().padLeft(2, '0');
  return '$y-$m-$d';
}

class CmsBannersScreen extends StatelessWidget {
  const CmsBannersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final session = diContainer<SessionService>();
    final canRead = session.hasAnyPermission([
      AdminPermissions.cmsWrite,
      AdminPermissions.usersRead,
    ]);
    final canWrite = session.hasPermission(AdminPermissions.cmsWrite);

    if (!canRead) {
      return const Center(
        child: Text('You do not have permission to view CMS banners.'),
      );
    }

    return BlocProvider(
      create: (_) =>
          diContainer<CmsBannersBloc>()..add(const CmsBannersEvent.started()),
      child: _CmsBannersView(canWrite: canWrite),
    );
  }
}

class _CmsBannersView extends StatelessWidget {
  const _CmsBannersView({required this.canWrite});

  final bool canWrite;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CmsBannersBloc, CmsBannersState>(
      listenWhen: (previous, current) =>
          previous.successMessage != current.successMessage ||
          previous.actionErrorMessage != current.actionErrorMessage,
      listener: (context, state) {
        if (state.actionErrorMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.actionErrorMessage!),
              backgroundColor: AppColors.error,
            ),
          );
          context.read<CmsBannersBloc>().add(
            const CmsBannersEvent.clearMessages(),
          );
          return;
        }

        if (state.successMessage != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.successMessage!)));
          context.read<CmsBannersBloc>().add(
            const CmsBannersEvent.clearMessages(),
          );
        }
      },
      builder: (context, state) {
        final isBusy = state.actionStatus == ProcessStatus.loading;
        final isLoading = state.status == ProcessStatus.loading;

        return ColoredBox(
          color: AppColors.background,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'In-app promo banners by placement and audience.',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Refresh',
                      onPressed: isBusy || isLoading
                          ? null
                          : () => context.read<CmsBannersBloc>().add(
                              const CmsBannersEvent.refreshRequested(),
                            ),
                      icon: const Icon(Icons.refresh),
                    ),
                    if (canWrite) ...[
                      const SizedBox(width: 8),
                      FilledButton.icon(
                        onPressed: isBusy ? null : () => _createOrEdit(context),
                        icon: const Icon(Icons.add),
                        label: const Text('Create banner'),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.search),
                          hintText: 'Search title, body, audience…',
                          isDense: true,
                        ),
                        onChanged: (value) => context
                            .read<CmsBannersBloc>()
                            .add(CmsBannersEvent.searchChanged(value)),
                      ),
                    ),
                    const SizedBox(width: 12),
                    SizedBox(
                      width: 200,
                      child: DropdownButtonFormField<BannerPlacement?>(
                        key: ValueKey(state.placementFilter?.apiValue ?? 'all'),
                        initialValue: state.placementFilter,
                        decoration: const InputDecoration(
                          labelText: 'Placement',
                          isDense: true,
                        ),
                        items: [
                          const DropdownMenuItem(
                            value: null,
                            child: Text('All'),
                          ),
                          for (final placement in BannerPlacement.values)
                            DropdownMenuItem(
                              value: placement,
                              child: Text(placement.label),
                            ),
                        ],
                        onChanged: (value) => context
                            .read<CmsBannersBloc>()
                            .add(CmsBannersEvent.placementFilterChanged(value)),
                      ),
                    ),
                    const SizedBox(width: 12),
                    FilterChip(
                      label: const Text('Show inactive'),
                      selected: state.showInactive,
                      onSelected: (value) => context.read<CmsBannersBloc>().add(
                        CmsBannersEvent.showInactiveChanged(value),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      '${state.visibleBanners.length} shown',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Expanded(child: _buildBody(context, state, isBusy, canWrite)),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildBody(
    BuildContext context,
    CmsBannersState state,
    bool isBusy,
    bool canWrite,
  ) {
    if (state.status == ProcessStatus.loading && state.banners.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.status == ProcessStatus.error && state.banners.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(state.errorMessage ?? 'Failed to load banners.'),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () => context.read<CmsBannersBloc>().add(
                const CmsBannersEvent.refreshRequested(),
              ),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    final banners = state.visibleBanners;
    if (banners.isEmpty) {
      return Center(
        child: Text(
          state.banners.isEmpty ? 'No banners yet.' : 'No matching banners.',
          style: Theme.of(
            context,
          ).textTheme.bodyLarge?.copyWith(color: AppColors.textSecondary),
        ),
      );
    }

    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minWidth: constraints.maxWidth),
              child: DataTable(
                headingRowColor: WidgetStatePropertyAll(
                  AppColors.primarySoft.withValues(alpha: 0.4),
                ),
                columns: [
                  const DataColumn(label: Text('Title')),
                  const DataColumn(label: Text('Placement')),
                  const DataColumn(label: Text('Audience')),
                  const DataColumn(label: Text('Schedule')),
                  const DataColumn(label: Text('CTA')),
                  const DataColumn(label: Text('Status')),
                  if (canWrite) const DataColumn(label: Text('Actions')),
                ],
                rows: [
                  for (final banner in banners)
                    DataRow(
                      cells: [
                        DataCell(
                          ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 200),
                            child: Text(
                              banner.title,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                        DataCell(Text(banner.bannerPlacement.label)),
                        DataCell(Text(banner.audience)),
                        DataCell(
                          Text(
                            '${_formatDate(banner.startsAt)} → ${_formatDate(banner.endsAt)}',
                          ),
                        ),
                        DataCell(
                          Text(
                            banner.ctaLabel == null || banner.ctaLabel!.isEmpty
                                ? '—'
                                : banner.ctaLabel!,
                          ),
                        ),
                        DataCell(_StatusChip(active: banner.isActive)),
                        if (canWrite)
                          DataCell(
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  tooltip: 'Edit',
                                  onPressed: isBusy
                                      ? null
                                      : () => _createOrEdit(
                                          context,
                                          existing: banner,
                                        ),
                                  icon: const Icon(Icons.edit_outlined),
                                ),
                                if (banner.isActive)
                                  IconButton(
                                    tooltip: 'Deactivate',
                                    onPressed: isBusy
                                        ? null
                                        : () => _confirmDeactivate(
                                            context,
                                            banner,
                                          ),
                                    icon: const Icon(
                                      Icons.visibility_off_outlined,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                      ],
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _createOrEdit(
    BuildContext context, {
    CmsBanner? existing,
  }) async {
    final result = await showCmsBannerDialog(
      context: context,
      existing: existing,
    );
    if (result == null || !context.mounted) {
      return;
    }

    final bloc = context.read<CmsBannersBloc>();
    if (existing == null) {
      bloc.add(
        CmsBannersEvent.createRequested(
          title: result.title,
          body: result.body,
          ctaLabel: result.ctaLabel,
          ctaUrl: result.ctaUrl,
          placement: result.placement,
          audience: result.audience,
          startsAt: result.startsAt,
          endsAt: result.endsAt,
          isActive: result.isActive,
        ),
      );
    } else {
      bloc.add(
        CmsBannersEvent.updateRequested(
          bannerId: existing.id,
          title: result.title,
          body: result.body,
          ctaLabel: result.ctaLabel,
          ctaUrl: result.ctaUrl,
          placement: result.placement,
          audience: result.audience,
          startsAt: result.startsAt,
          endsAt: result.endsAt,
          isActive: result.isActive,
        ),
      );
    }
  }

  Future<void> _confirmDeactivate(
    BuildContext context,
    CmsBanner banner,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Deactivate banner'),
        content: Text('Deactivate “${banner.title}”?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Deactivate'),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) {
      return;
    }

    context.read<CmsBannersBloc>().add(
      CmsBannersEvent.deactivateRequested(banner.id),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.active});

  final bool active;

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(active ? 'Active' : 'Inactive'),
      visualDensity: VisualDensity.compact,
      side: BorderSide.none,
      backgroundColor: active
          ? AppColors.success.withValues(alpha: 0.15)
          : AppColors.border,
      labelStyle: TextStyle(
        color: active ? AppColors.success : AppColors.textSecondary,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
