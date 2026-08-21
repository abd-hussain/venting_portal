import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:venting_portal/di/di_container.dart';
import 'package:venting_portal/domain/entities/cms_page.dart';
import 'package:venting_portal/domain/enums/admin_permissions.dart';
import 'package:venting_portal/domain/enums/cms_page_status.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/services/session_service.dart';
import 'package:venting_portal/presentation/cms/pages/bloc/cms_pages_bloc.dart';
import 'package:venting_portal/presentation/cms/pages/bloc/cms_pages_event.dart';
import 'package:venting_portal/presentation/cms/pages/bloc/cms_pages_state.dart';
import 'package:venting_portal/presentation/cms/pages/widgets/cms_page_dialog.dart';
import 'package:venting_portal/theme/app_colors.dart';

String _formatDateTime(DateTime value) {
  final local = value.toLocal();
  final y = local.year.toString().padLeft(4, '0');
  final m = local.month.toString().padLeft(2, '0');
  final d = local.day.toString().padLeft(2, '0');
  final hh = local.hour.toString().padLeft(2, '0');
  final mm = local.minute.toString().padLeft(2, '0');
  return '$y-$m-$d $hh:$mm';
}

class CmsPagesScreen extends StatelessWidget {
  const CmsPagesScreen({super.key});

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
        child: Text('You do not have permission to view CMS pages.'),
      );
    }

    return BlocProvider(
      create: (_) =>
          diContainer<CmsPagesBloc>()..add(const CmsPagesEvent.started()),
      child: _CmsPagesView(canWrite: canWrite),
    );
  }
}

class _CmsPagesView extends StatelessWidget {
  const _CmsPagesView({required this.canWrite});

  final bool canWrite;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CmsPagesBloc, CmsPagesState>(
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
          context.read<CmsPagesBloc>().add(const CmsPagesEvent.clearMessages());
          return;
        }

        if (state.successMessage != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.successMessage!)));
          context.read<CmsPagesBloc>().add(const CmsPagesEvent.clearMessages());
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
                        'Help, legal, and marketing pages served to the mobile apps.',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Refresh',
                      onPressed: isBusy || isLoading
                          ? null
                          : () => context.read<CmsPagesBloc>().add(
                              const CmsPagesEvent.refreshRequested(),
                            ),
                      icon: const Icon(Icons.refresh),
                    ),
                    if (canWrite) ...[
                      const SizedBox(width: 8),
                      FilledButton.icon(
                        onPressed: isBusy ? null : () => _createOrEdit(context),
                        icon: const Icon(Icons.add),
                        label: const Text('Create page'),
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
                          hintText: 'Search by slug, title, or locale…',
                          isDense: true,
                        ),
                        onChanged: (value) => context.read<CmsPagesBloc>().add(
                          CmsPagesEvent.searchChanged(value),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    SizedBox(
                      width: 180,
                      child: DropdownButtonFormField<CmsPageStatus?>(
                        key: ValueKey(state.statusFilter?.apiValue ?? 'all'),
                        initialValue: state.statusFilter,
                        decoration: const InputDecoration(
                          labelText: 'Status',
                          isDense: true,
                        ),
                        items: [
                          const DropdownMenuItem(
                            value: null,
                            child: Text('All'),
                          ),
                          for (final status in CmsPageStatus.values)
                            DropdownMenuItem(
                              value: status,
                              child: Text(status.label),
                            ),
                        ],
                        onChanged: (value) => context.read<CmsPagesBloc>().add(
                          CmsPagesEvent.statusFilterChanged(value),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      '${state.visiblePages.length} shown',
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
    CmsPagesState state,
    bool isBusy,
    bool canWrite,
  ) {
    if (state.status == ProcessStatus.loading && state.pages.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.status == ProcessStatus.error && state.pages.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(state.errorMessage ?? 'Failed to load CMS pages.'),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () => context.read<CmsPagesBloc>().add(
                const CmsPagesEvent.refreshRequested(),
              ),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    final pages = state.visiblePages;
    if (pages.isEmpty) {
      return Center(
        child: Text(
          state.pages.isEmpty ? 'No CMS pages yet.' : 'No matching pages.',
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
                  const DataColumn(label: Text('Slug')),
                  const DataColumn(label: Text('Locale')),
                  const DataColumn(label: Text('Status')),
                  const DataColumn(label: Text('Updated')),
                  if (canWrite) const DataColumn(label: Text('Actions')),
                ],
                rows: [
                  for (final page in pages)
                    DataRow(
                      cells: [
                        DataCell(
                          ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 220),
                            child: Text(
                              page.title,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                        DataCell(
                          SelectableText(
                            page.slug,
                            style: const TextStyle(fontFamily: 'monospace'),
                          ),
                        ),
                        DataCell(Text(page.locale)),
                        DataCell(_StatusChip(status: page.pageStatus)),
                        DataCell(Text(_formatDateTime(page.updatedAt))),
                        if (canWrite)
                          DataCell(
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (page.pageStatus != CmsPageStatus.published)
                                  IconButton(
                                    tooltip: 'Publish',
                                    onPressed: isBusy
                                        ? null
                                        : () =>
                                              context.read<CmsPagesBloc>().add(
                                                CmsPagesEvent.publishRequested(
                                                  page.id,
                                                ),
                                              ),
                                    icon: const Icon(Icons.publish_outlined),
                                  ),
                                IconButton(
                                  tooltip: 'Edit',
                                  onPressed: isBusy
                                      ? null
                                      : () => _createOrEdit(
                                          context,
                                          existing: page,
                                        ),
                                  icon: const Icon(Icons.edit_outlined),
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

  Future<void> _createOrEdit(BuildContext context, {CmsPage? existing}) async {
    final result = await showCmsPageDialog(
      context: context,
      existing: existing,
    );
    if (result == null || !context.mounted) {
      return;
    }

    final bloc = context.read<CmsPagesBloc>();
    if (existing == null) {
      bloc.add(
        CmsPagesEvent.createRequested(
          slug: result.slug,
          title: result.title,
          locale: result.locale,
          bodyMarkdown: result.bodyMarkdown,
        ),
      );
    } else {
      bloc.add(
        CmsPagesEvent.updateRequested(
          pageId: existing.id,
          slug: result.slug,
          title: result.title,
          locale: result.locale,
          bodyMarkdown: result.bodyMarkdown,
          status: result.status,
        ),
      );
    }
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status});

  final CmsPageStatus status;

  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      CmsPageStatus.published => AppColors.success,
      CmsPageStatus.draft => AppColors.primaryDark,
      CmsPageStatus.archived => AppColors.textSecondary,
    };

    return Chip(
      label: Text(status.label),
      visualDensity: VisualDensity.compact,
      side: BorderSide.none,
      backgroundColor: color.withValues(alpha: 0.12),
      labelStyle: TextStyle(color: color, fontWeight: FontWeight.w600),
    );
  }
}
