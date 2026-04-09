import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:habittracker/core/data/repositories/domain/habit.dart';
import 'package:habittracker/features/dashboard/domain/sort_order.dart';
import 'package:habittracker/features/dashboard/presentation/bloc/dashboard_event.dart';
import 'package:habittracker/features/dashboard/presentation/bloc/dashboard_state.dart';
import 'package:habittracker/features/dashboard/usecase/get_dashboard_usecase.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final GetDashboardUseCase _getDashboardUseCase;

  SortOrder _sortOrder = SortOrder.createdDate;

  DashboardBloc(this._getDashboardUseCase) : super(const DashboardLoading()) {
    on<LoadHabit>(_onLoadHabitList);
    on<SortHabits>(_onSortHabits);
  }

  Future<void> _onLoadHabitList(
    LoadHabit event,
    Emitter<DashboardState> emit,
  ) async {
    emit(const DashboardLoading());
    try {
      final response = await _getDashboardUseCase();
      if (response == null || response.isEmpty) {
        emit(DashboardEmpty());
      } else {
        final sorted = _sortHabits(response, _sortOrder);
        emit(DashboardLoaded(sorted));
      }
    } catch (e) {
      emit(DashboardError(e.toString()));
    }
  }

  Future<void> _onSortHabits(
    SortHabits event,
    Emitter<DashboardState> emit,
  ) async {
    _sortOrder = event.sortOrder;
    final currentState = state;
    if (currentState is DashboardLoaded) {
      final sorted = _sortHabits(currentState.habits, _sortOrder);
      emit(DashboardLoaded(sorted));
    }
  }

  List<Habit> _sortHabits(List<Habit> habits, SortOrder order) {
    final sortedHabits = List<Habit>.from(habits);
    switch (order) {
      case SortOrder.createdDate:
        sortedHabits.sort((a, b) => b.createdDate.compareTo(a.createdDate));
        break;
      case SortOrder.name:
        sortedHabits.sort((a, b) => a.name.compareTo(b.name));
        break;
    }
    return sortedHabits;
  }
}
