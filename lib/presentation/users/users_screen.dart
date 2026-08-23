import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:venting_portal/di/di_container.dart';
import 'package:venting_portal/domain/enums/admin_permissions.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/enums/user_enums.dart';
import 'package:venting_portal/domain/services/session_service.dart';
import 'package:venting_portal/presentation/users/bloc/users_bloc.dart';
import 'package:venting_portal/presentation/users/bloc/users_event.dart';
import 'package:venting_portal/presentation/users/bloc/users_state.dart';
import 'package:venting_portal/presentation/widgets/role_empty_state.dart';
import 'package:venting_portal/theme/app_colors.dart';
import 'package:venting_portal/utils/app_routes.dart';

String _formatDateTime(DateTime value) {
  final local = value.toLocal();
  final y = local.year.toString().padLeft(4, '0');
  final m = local.month.toString().padLeft(2, '0');
  final d = local.day.toString().padLeft(2, '0');
  final hh = local.hour.toString().padLeft(2, '0');
  final mm = local.minute.toString().padLeft(2, '0');
  return '$y-$m-$d $hh:$mm';
}

class UsersScreen extends StatelessWidget {
  const UsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final canRead = diContainer<SessionService>().hasPermission(
      AdminPermissions.usersRead,
    );

    if (!canRead) {
      return const Center(
        child: Text('You do not have permission to view users.'),
      );
    }

    return BlocProvider(
      create: (_) => diContainer<UsersBloc>()..add(const UsersEvent.started()),
      child: const _UsersView(),
    );
  }
}

class _UsersView extends StatelessWidget {
  const _UsersView();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UsersBloc, UsersState>(
      builder: (context, state) {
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
                        'Search ventors and listeners by email. Open a dossier to suspend, ban, or add notes.',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Refresh',
                      onPressed: () => context.read<UsersBloc>().add(
                        const UsersEvent.refreshRequested(),
                      ),
                      icon: const Icon(Icons.refresh),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.centerLeft,
                  child: SegmentedButton<int>(
                    segments: const [
                      ButtonSegment(value: 0, label: Text('Users')),
                      ButtonSegment(value: 1, label: Text('Ventors')),
                      ButtonSegment(value: 2, label: Text('Listeners')),
                    ],
                    selected: {state.tabIndex},
                    onSelectionChanged: (values) {
                      context.read<UsersBloc>().add(
                        UsersEvent.tabChanged(values.first),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: switch (state.tabIndex) {
                    1 => _VentorsTab(state: state),
                    2 => _ListenersTab(state: state),
                    _ => _UsersTab(state: state),
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _UsersTab extends StatefulWidget {
  const _UsersTab({required this.state});

  final UsersState state;

  @override
  State<_UsersTab> createState() => _UsersTabState();
}

class _UsersTabState extends State<_UsersTab> {
  late final TextEditingController _queryController;

  @override
  void initState() {
    super.initState();
    _queryController = TextEditingController(text: widget.state.query);
  }

  @override
  void dispose() {
    _queryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    final totalPages = (state.usersTotal / state.usersPageSize).ceil().clamp(
      1,
      9999,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _queryController,
                decoration: const InputDecoration(
                  labelText: 'Search by email',
                  helperText: 'Partial email match',
                  isDense: true,
                  prefixIcon: Icon(Icons.search),
                ),
                keyboardType: TextInputType.emailAddress,
                onChanged: (value) => context.read<UsersBloc>().add(
                  UsersEvent.queryChanged(value),
                ),
                onSubmitted: (_) => context.read<UsersBloc>().add(
                  const UsersEvent.applyUserFiltersRequested(),
                ),
              ),
            ),
            const SizedBox(width: 12),
            FilledButton(
              onPressed: () => context.read<UsersBloc>().add(
                const UsersEvent.applyUserFiltersRequested(),
              ),
              child: const Text('Search'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            FilterChip(
              label: const Text('All roles'),
              selected: state.roleFilter == null,
              onSelected: (_) => context.read<UsersBloc>().add(
                const UsersEvent.roleFilterChanged(null),
              ),
            ),
            for (final role in PortalUserRole.values)
              FilterChip(
                label: Text(role.label),
                selected: state.roleFilter == role,
                onSelected: (_) => context.read<UsersBloc>().add(
                  UsersEvent.roleFilterChanged(role),
                ),
              ),
            const SizedBox(width: 8),
            FilterChip(
              label: const Text('Any status'),
              selected: state.activeFilter == null,
              onSelected: (_) => context.read<UsersBloc>().add(
                const UsersEvent.activeFilterChanged(null),
              ),
            ),
            FilterChip(
              label: const Text('Active'),
              selected: state.activeFilter == true,
              onSelected: (_) => context.read<UsersBloc>().add(
                const UsersEvent.activeFilterChanged(true),
              ),
            ),
            FilterChip(
              label: const Text('Inactive'),
              selected: state.activeFilter == false,
              onSelected: (_) => context.read<UsersBloc>().add(
                const UsersEvent.activeFilterChanged(false),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Expanded(child: _buildTable(context, state)),
        const SizedBox(height: 12),
        _PaginationRow(
          total: state.usersTotal,
          page: state.usersPage,
          totalPages: totalPages,
          onPrev: () => context.read<UsersBloc>().add(
            UsersEvent.usersPageChanged(state.usersPage - 1),
          ),
          onNext: () => context.read<UsersBloc>().add(
            UsersEvent.usersPageChanged(state.usersPage + 1),
          ),
        ),
      ],
    );
  }

  Widget _buildTable(BuildContext context, UsersState state) {
    if (state.usersStatus == ProcessStatus.loading && state.users.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (state.usersStatus == ProcessStatus.error && state.users.isEmpty) {
      return _ErrorRetry(
        message: state.usersErrorMessage ?? 'Failed to load users.',
        onRetry: () =>
            context.read<UsersBloc>().add(const UsersEvent.refreshRequested()),
      );
    }
    if (state.users.isEmpty) {
      return const RoleEmptyState(
        module: 'users',
        message: 'No users found.',
        icon: Icons.people_outline,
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
                columns: const [
                  DataColumn(label: Text('Email')),
                  DataColumn(label: Text('Role')),
                  DataColumn(label: Text('Status')),
                  DataColumn(label: Text('Created')),
                  DataColumn(label: Text('Last login')),
                  DataColumn(label: Text('')),
                ],
                rows: [
                  for (final user in state.users)
                    DataRow(
                      cells: [
                        DataCell(Text(user.email)),
                        DataCell(Text(user.userRole?.label ?? user.role)),
                        DataCell(
                          _ActiveChip(
                            isActive: user.isActive,
                            suspendedUntil: user.suspendedUntil,
                          ),
                        ),
                        DataCell(Text(_formatDateTime(user.createdAt))),
                        DataCell(
                          Text(
                            user.lastLoginAt == null
                                ? '—'
                                : _formatDateTime(user.lastLoginAt!),
                          ),
                        ),
                        DataCell(
                          IconButton(
                            tooltip: 'Open dossier',
                            onPressed: () =>
                                context.push(AppRoutes.userDetailPath(user.id)),
                            icon: const Icon(Icons.open_in_new),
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
}

class _VentorsTab extends StatefulWidget {
  const _VentorsTab({required this.state});

  final UsersState state;

  @override
  State<_VentorsTab> createState() => _VentorsTabState();
}

class _VentorsTabState extends State<_VentorsTab> {
  late final TextEditingController _queryController;

  @override
  void initState() {
    super.initState();
    _queryController = TextEditingController(text: widget.state.ventorQuery);
  }

  @override
  void dispose() {
    _queryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    final totalPages = (state.ventorsTotal / state.ventorsPageSize)
        .ceil()
        .clamp(1, 9999);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _queryController,
                decoration: const InputDecoration(
                  labelText: 'Search by email',
                  helperText: 'Partial email match',
                  isDense: true,
                  prefixIcon: Icon(Icons.search),
                ),
                keyboardType: TextInputType.emailAddress,
                onChanged: (value) => context.read<UsersBloc>().add(
                  UsersEvent.ventorQueryChanged(value),
                ),
                onSubmitted: (_) => context.read<UsersBloc>().add(
                  const UsersEvent.applyVentorFiltersRequested(),
                ),
              ),
            ),
            const SizedBox(width: 12),
            FilledButton(
              onPressed: () => context.read<UsersBloc>().add(
                const UsersEvent.applyVentorFiltersRequested(),
              ),
              child: const Text('Search'),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Expanded(child: _buildTable(context, state)),
        const SizedBox(height: 12),
        _PaginationRow(
          total: state.ventorsTotal,
          page: state.ventorsPage,
          totalPages: totalPages,
          onPrev: () => context.read<UsersBloc>().add(
            UsersEvent.ventorsPageChanged(state.ventorsPage - 1),
          ),
          onNext: () => context.read<UsersBloc>().add(
            UsersEvent.ventorsPageChanged(state.ventorsPage + 1),
          ),
        ),
      ],
    );
  }

  Widget _buildTable(BuildContext context, UsersState state) {
    if (state.ventorsStatus == ProcessStatus.loading && state.ventors.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (state.ventorsStatus == ProcessStatus.error && state.ventors.isEmpty) {
      return _ErrorRetry(
        message: state.ventorsErrorMessage ?? 'Failed to load ventors.',
        onRetry: () =>
            context.read<UsersBloc>().add(const UsersEvent.refreshRequested()),
      );
    }
    if (state.ventors.isEmpty) {
      return const RoleEmptyState(
        module: 'users',
        message: 'No ventors found.',
        icon: Icons.people_outline,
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
                columns: const [
                  DataColumn(label: Text('Nickname')),
                  DataColumn(label: Text('Email')),
                  DataColumn(label: Text('Points')),
                  DataColumn(label: Text('Sessions')),
                  DataColumn(label: Text('Active')),
                  DataColumn(label: Text('')),
                ],
                rows: [
                  for (final ventor in state.ventors)
                    DataRow(
                      cells: [
                        DataCell(Text(ventor.nickname)),
                        DataCell(Text(ventor.email)),
                        DataCell(Text('${ventor.pointsBalance}')),
                        DataCell(Text('${ventor.completedSessionsCount}')),
                        DataCell(_ActiveChip(isActive: ventor.isActive)),
                        DataCell(
                          IconButton(
                            tooltip: 'Open dossier',
                            onPressed: () => context.push(
                              AppRoutes.userDetailPath(ventor.id),
                            ),
                            icon: const Icon(Icons.open_in_new),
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
}

class _ListenersTab extends StatefulWidget {
  const _ListenersTab({required this.state});

  final UsersState state;

  @override
  State<_ListenersTab> createState() => _ListenersTabState();
}

class _ListenersTabState extends State<_ListenersTab> {
  late final TextEditingController _queryController;

  @override
  void initState() {
    super.initState();
    _queryController = TextEditingController(text: widget.state.listenerQuery);
  }

  @override
  void dispose() {
    _queryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    final totalPages = (state.listenersTotal / state.listenersPageSize)
        .ceil()
        .clamp(1, 9999);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _queryController,
                decoration: const InputDecoration(
                  labelText: 'Search by email',
                  helperText: 'Partial email match',
                  isDense: true,
                  prefixIcon: Icon(Icons.search),
                ),
                keyboardType: TextInputType.emailAddress,
                onChanged: (value) => context.read<UsersBloc>().add(
                  UsersEvent.listenerQueryChanged(value),
                ),
                onSubmitted: (_) => context.read<UsersBloc>().add(
                  const UsersEvent.applyListenerFiltersRequested(),
                ),
              ),
            ),
            const SizedBox(width: 12),
            FilledButton(
              onPressed: () => context.read<UsersBloc>().add(
                const UsersEvent.applyListenerFiltersRequested(),
              ),
              child: const Text('Search'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            FilterChip(
              label: const Text('All'),
              selected: state.listenerStatusFilter == null,
              onSelected: (_) => context.read<UsersBloc>().add(
                const UsersEvent.listenerStatusFilterChanged(null),
              ),
            ),
            for (final status in ListenerProfileStatus.values)
              FilterChip(
                label: Text(status.label),
                selected: state.listenerStatusFilter == status,
                onSelected: (_) => context.read<UsersBloc>().add(
                  UsersEvent.listenerStatusFilterChanged(status),
                ),
              ),
          ],
        ),
        const SizedBox(height: 16),
        Expanded(child: _buildTable(context, state)),
        const SizedBox(height: 12),
        _PaginationRow(
          total: state.listenersTotal,
          page: state.listenersPage,
          totalPages: totalPages,
          onPrev: () => context.read<UsersBloc>().add(
            UsersEvent.listenersPageChanged(state.listenersPage - 1),
          ),
          onNext: () => context.read<UsersBloc>().add(
            UsersEvent.listenersPageChanged(state.listenersPage + 1),
          ),
        ),
      ],
    );
  }

  Widget _buildTable(BuildContext context, UsersState state) {
    if (state.listenersStatus == ProcessStatus.loading &&
        state.listeners.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (state.listenersStatus == ProcessStatus.error &&
        state.listeners.isEmpty) {
      return _ErrorRetry(
        message: state.listenersErrorMessage ?? 'Failed to load listeners.',
        onRetry: () =>
            context.read<UsersBloc>().add(const UsersEvent.refreshRequested()),
      );
    }
    if (state.listeners.isEmpty) {
      return const RoleEmptyState(
        module: 'users',
        message: 'No listeners found.',
        icon: Icons.headset_mic_outlined,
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
                columns: const [
                  DataColumn(label: Text('Name')),
                  DataColumn(label: Text('Email')),
                  DataColumn(label: Text('Status')),
                  DataColumn(label: Text('Rate')),
                  DataColumn(label: Text('Rating')),
                  DataColumn(label: Text('Sessions')),
                  DataColumn(label: Text('Favorites')),
                  DataColumn(label: Text('Online')),
                  DataColumn(label: Text('')),
                ],
                rows: [
                  for (final listener in state.listeners)
                    DataRow(
                      cells: [
                        DataCell(Text(listener.fullName)),
                        DataCell(Text(listener.email)),
                        DataCell(
                          Text(
                            listener.status?.label ?? listener.profileStatus,
                          ),
                        ),
                        DataCell(
                          Text(
                            '\$${listener.ratePerMinute.toStringAsFixed(2)}/min',
                          ),
                        ),
                        DataCell(
                          Text(
                            '${listener.rating.toStringAsFixed(1)} · ${listener.ratingCount} reviews',
                          ),
                        ),
                        DataCell(Text('${listener.sessionCount}')),
                        DataCell(Text('${listener.favoriteCount}')),
                        DataCell(
                          Icon(
                            listener.isOnline
                                ? Icons.circle
                                : Icons.circle_outlined,
                            size: 12,
                            color: listener.isOnline
                                ? AppColors.success
                                : AppColors.textSecondary,
                          ),
                        ),
                        DataCell(
                          IconButton(
                            tooltip: 'Open dossier',
                            onPressed: () => context.push(
                              AppRoutes.userDetailPath(listener.id),
                            ),
                            icon: const Icon(Icons.open_in_new),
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
}

class _PaginationRow extends StatelessWidget {
  const _PaginationRow({
    required this.total,
    required this.page,
    required this.totalPages,
    required this.onPrev,
    required this.onNext,
  });

  final int total;
  final int page;
  final int totalPages;
  final VoidCallback onPrev;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          '$total total · page $page of $totalPages',
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
        ),
        const Spacer(),
        IconButton(
          onPressed: page > 1 ? onPrev : null,
          icon: const Icon(Icons.chevron_left),
        ),
        IconButton(
          onPressed: page < totalPages ? onNext : null,
          icon: const Icon(Icons.chevron_right),
        ),
      ],
    );
  }
}

class _ErrorRetry extends StatelessWidget {
  const _ErrorRetry({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(message),
          const SizedBox(height: 12),
          FilledButton(onPressed: onRetry, child: const Text('Retry')),
        ],
      ),
    );
  }
}

class _ActiveChip extends StatelessWidget {
  const _ActiveChip({required this.isActive, this.suspendedUntil});

  final bool isActive;
  final DateTime? suspendedUntil;

  @override
  Widget build(BuildContext context) {
    final suspended =
        suspendedUntil != null &&
        suspendedUntil!.isAfter(DateTime.now().toUtc());
    final label = !isActive
        ? 'Inactive'
        : suspended
        ? 'Suspended'
        : 'Active';
    final color = !isActive
        ? AppColors.error
        : suspended
        ? AppColors.primaryDark
        : AppColors.success;

    return Chip(
      label: Text(label),
      visualDensity: VisualDensity.compact,
      side: BorderSide(color: color.withValues(alpha: 0.4)),
      backgroundColor: color.withValues(alpha: 0.12),
      labelStyle: TextStyle(color: color, fontWeight: FontWeight.w600),
    );
  }
}
