import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:venting_portal/di/di_container.dart';
import 'package:venting_portal/domain/entities/catalog_item.dart';
import 'package:venting_portal/domain/enums/admin_permissions.dart';
import 'package:venting_portal/domain/enums/catalog_type.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/services/session_service.dart';
import 'package:venting_portal/presentation/catalogs/bloc/catalogs_bloc.dart';
import 'package:venting_portal/presentation/catalogs/bloc/catalogs_event.dart';
import 'package:venting_portal/presentation/catalogs/bloc/catalogs_state.dart';
import 'package:venting_portal/presentation/catalogs/widgets/catalog_upsert_dialog.dart';
import 'package:venting_portal/theme/app_colors.dart';

class CatalogsScreen extends StatelessWidget {
  const CatalogsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final session = diContainer<SessionService>();
    final canRead = session.hasAnyPermission([
      AdminPermissions.catalogsWrite,
      AdminPermissions.usersRead,
    ]);
    final canWrite = session.hasPermission(AdminPermissions.catalogsWrite);

    if (!canRead) {
      return const Center(
        child: Text('You do not have permission to view catalogs.'),
      );
    }

    return BlocProvider(
      create: (_) =>
          diContainer<CatalogsBloc>()..add(const CatalogsEvent.started()),
      child: _CatalogsView(canWrite: canWrite),
    );
  }
}

class _CatalogsView extends StatelessWidget {
  const _CatalogsView({required this.canWrite});

  final bool canWrite;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CatalogsBloc, CatalogsState>(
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
          context.read<CatalogsBloc>().add(const CatalogsEvent.clearMessages());
          return;
        }

        if (state.successMessage != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.successMessage!)));
          context.read<CatalogsBloc>().add(const CatalogsEvent.clearMessages());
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
                        'Manage lookup values used across listener onboarding and matching.',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Refresh',
                      onPressed: isBusy || isLoading
                          ? null
                          : () => context.read<CatalogsBloc>().add(
                              const CatalogsEvent.refreshRequested(),
                            ),
                      icon: const Icon(Icons.refresh),
                    ),
                    if (canWrite) ...[
                      const SizedBox(width: 8),
                      FilledButton.icon(
                        onPressed: isBusy
                            ? null
                            : () => _upsert(context, state.selectedType),
                        icon: const Icon(Icons.add),
                        label: Text('Add ${state.selectedType.label}'),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 16),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: SegmentedButton<CatalogType>(
                    showSelectedIcon: false,
                    segments: [
                      for (final type in CatalogType.values)
                        ButtonSegment(value: type, label: Text(type.label)),
                    ],
                    selected: {state.selectedType},
                    onSelectionChanged: (values) {
                      context.read<CatalogsBloc>().add(
                        CatalogsEvent.tabChanged(values.first),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  state.selectedType.description,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.search),
                          hintText: 'Search by id or name…',
                          isDense: true,
                        ),
                        onChanged: (value) => context.read<CatalogsBloc>().add(
                          CatalogsEvent.searchChanged(value),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    FilterChip(
                      label: const Text('Show inactive'),
                      selected: state.showInactive,
                      onSelected: (value) => context.read<CatalogsBloc>().add(
                        CatalogsEvent.showInactiveChanged(value),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      '${state.visibleItems.length} shown',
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
    CatalogsState state,
    bool isBusy,
    bool canWrite,
  ) {
    if (state.status == ProcessStatus.loading &&
        state.itemsFor(state.selectedType).isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.status == ProcessStatus.error) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(state.errorMessage ?? 'Failed to load catalogs.'),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () => context.read<CatalogsBloc>().add(
                const CatalogsEvent.refreshRequested(),
              ),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    final items = state.visibleItems;
    if (items.isEmpty) {
      return Center(
        child: Text(
          state.searchQuery.trim().isEmpty
              ? 'No ${state.selectedType.label.toLowerCase()} yet.'
              : 'No matching items.',
          style: Theme.of(
            context,
          ).textTheme.bodyLarge?.copyWith(color: AppColors.textSecondary),
        ),
      );
    }

    final showTopic = state.selectedType == CatalogType.comfortAreas;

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
                  const DataColumn(label: Text('Image')),
                  const DataColumn(label: Text('ID')),
                  const DataColumn(label: Text('English')),
                  const DataColumn(label: Text('Arabic')),
                  if (showTopic) const DataColumn(label: Text('Topic group')),
                  const DataColumn(label: Text('Status')),
                  if (canWrite) const DataColumn(label: Text('Actions')),
                ],
                rows: [
                  for (final item in items)
                    DataRow(
                      cells: [
                        DataCell(_CatalogImageCell(item: item)),
                        DataCell(
                          SelectableText(
                            item.id,
                            style: const TextStyle(fontFamily: 'monospace'),
                          ),
                        ),
                        DataCell(Text(item.nameEn)),
                        DataCell(
                          Text(item.nameAr, textDirection: TextDirection.rtl),
                        ),
                        if (showTopic) DataCell(Text(item.topicGroup ?? '—')),
                        DataCell(_StatusChip(active: item.isActive)),
                        if (canWrite)
                          DataCell(
                            IconButton(
                              tooltip: 'Edit',
                              onPressed: isBusy
                                  ? null
                                  : () => _upsert(
                                      context,
                                      state.selectedType,
                                      existing: item,
                                    ),
                              icon: const Icon(Icons.edit_outlined),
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

  Future<void> _upsert(
    BuildContext context,
    CatalogType type, {
    CatalogItem? existing,
  }) async {
    final bloc = context.read<CatalogsBloc>();
    final existingIds = bloc.state
        .itemsFor(type)
        .map((item) => item.id)
        .toSet();

    final result = await showCatalogUpsertDialog(
      context: context,
      type: type,
      existing: existing,
      existingIds: existingIds,
    );
    if (result == null || !context.mounted) {
      return;
    }

    context.read<CatalogsBloc>().add(
      CatalogsEvent.upsertRequested(
        type: type,
        id: result.id,
        nameEn: result.nameEn,
        nameAr: result.nameAr,
        isActive: result.isActive,
        topicGroup: result.topicGroup,
        imageBytes: result.imageBytes,
        imageFileName: result.imageFileName,
      ),
    );
  }
}

class _CatalogImageCell extends StatelessWidget {
  const _CatalogImageCell({required this.item});

  final CatalogItem item;

  @override
  Widget build(BuildContext context) {
    if (!item.hasImage) {
      return Tooltip(
        message: 'Missing image',
        child: Container(
          width: 40,
          height: 40,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.error.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: AppColors.error.withValues(alpha: 0.4)),
          ),
          child: const Icon(
            Icons.warning_amber,
            size: 18,
            color: AppColors.error,
          ),
        ),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(6),
      child: Image.network(
        item.imageUrl!,
        width: 40,
        height: 40,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => Container(
          width: 40,
          height: 40,
          alignment: Alignment.center,
          color: AppColors.border,
          child: const Icon(Icons.broken_image_outlined, size: 18),
        ),
      ),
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
