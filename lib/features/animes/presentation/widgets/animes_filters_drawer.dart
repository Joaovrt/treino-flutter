import 'package:first_flutter_application/core/spacing/app_spacing.dart';
import 'package:first_flutter_application/core/typography/app_typography.dart';
import 'package:first_flutter_application/features/animes/domain/entities/anime_filters.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/animes_filters_cubit.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/animes_filters_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AnimesFiltersDrawer extends StatefulWidget {
  final AnimeFilters defaultFilters;

  const AnimesFiltersDrawer({super.key, required this.defaultFilters});

  @override
  State<AnimesFiltersDrawer> createState() => _AnimesFiltersDrawerState();
}

class _AnimesFiltersDrawerState extends State<AnimesFiltersDrawer> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: context.read<AnimesFiltersCubit>().state.currentFilters.q ?? '');
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Filters', style: AppTypography.heading1),
            SizedBox(height: AppSpacing.md),
            Text('Search Query', style: AppTypography.label),
            BlocBuilder<AnimesFiltersCubit, AnimesFiltersState>(
              buildWhen: (previous, current) => previous.currentFilters.q != current.currentFilters.q,
              builder: (context, state) {
                final cubit = context.read<AnimesFiltersCubit>();
                final currentText = _controller.text;
                final stateText = state.currentFilters.q ?? '';
                if (currentText != stateText) {
                  _controller.text = stateText;
                  _controller.selection = TextSelection.collapsed(offset: stateText.length);
                }
                return TextField(
                  controller: _controller,
                  onChanged: (value) => cubit.updateQ(value.isEmpty ? null : value),
                  decoration: const InputDecoration(hintText: 'Enter search query'),
                );
              },
            ),
            SizedBox(height: AppSpacing.md),
            BlocBuilder<AnimesFiltersCubit, AnimesFiltersState>(
              buildWhen: (previous, current) => previous.currentFilters.type != current.currentFilters.type,
              builder: (context, state) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Type', style: AppTypography.label),
                    DropdownButton<AnimeType?>(
                      value: state.currentFilters.type,
                      items: [
                        const DropdownMenuItem(value: null, child: Text('All')),
                        ...AnimeType.values.map((type) => DropdownMenuItem(value: type, child: Text(type.name))),
                      ],
                      onChanged: (value) => context.read<AnimesFiltersCubit>().updateType(value),
                    ),
                  ],
                );
              },
            ),
            SizedBox(height: AppSpacing.md),
            BlocBuilder<AnimesFiltersCubit, AnimesFiltersState>(
              buildWhen: (previous, current) => previous.currentFilters.status != current.currentFilters.status,
              builder: (context, state) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Status', style: AppTypography.label),
                    DropdownButton<AnimeStatus?>(
                      value: state.currentFilters.status,
                      items: [
                        const DropdownMenuItem(value: null, child: Text('All')),
                        ...AnimeStatus.values.map((status) => DropdownMenuItem(value: status, child: Text(status.name))),
                      ],
                      onChanged: (value) => context.read<AnimesFiltersCubit>().updateStatus(value),
                    ),
                  ],
                );
              },
            ),
            SizedBox(height: AppSpacing.md),
            BlocBuilder<AnimesFiltersCubit, AnimesFiltersState>(
              buildWhen: (previous, current) => previous.currentFilters.orderBy != current.currentFilters.orderBy,
              builder: (context, state) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Order By', style: AppTypography.label),
                    DropdownButton<AnimeOrderBy?>(
                      value: state.currentFilters.orderBy,
                      items: [
                        const DropdownMenuItem(value: null, child: Text('Default')),
                        ...AnimeOrderBy.values.map((order) => DropdownMenuItem(value: order, child: Text(order.name))),
                      ],
                      onChanged: (value) => context.read<AnimesFiltersCubit>().updateOrderBy(value),
                    ),
                  ],
                );
              },
            ),
            SizedBox(height: AppSpacing.md),
            BlocBuilder<AnimesFiltersCubit, AnimesFiltersState>(
              buildWhen: (previous, current) => previous.currentFilters.sort != current.currentFilters.sort,
              builder: (context, state) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Sort', style: AppTypography.label),
                    DropdownButton<AnimeSort?>(
                      value: state.currentFilters.sort,
                      items: [
                        const DropdownMenuItem(value: null, child: Text('Default')),
                        ...AnimeSort.values.map((sort) => DropdownMenuItem(value: sort, child: Text(sort.name))),
                      ],
                      onChanged: (value) => context.read<AnimesFiltersCubit>().updateSort(value),
                    ),
                  ],
                );
              },
            ),
            SizedBox(height: AppSpacing.xl),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () => context.read<AnimesFiltersCubit>().reset(widget.defaultFilters),
                  child: const Text('Reset'),
                ),
                ElevatedButton(
                  onPressed: () => context.read<AnimesFiltersCubit>().apply(),
                  child: const Text('Apply'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}