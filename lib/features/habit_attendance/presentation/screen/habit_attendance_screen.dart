import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:habittracker/core/data/repositories/domain/habit.dart';
import 'package:habittracker/core/di/injection.dart';
import 'package:habittracker/core/theme/app_colors.dart';
import 'package:habittracker/features/habit_attendance/presentation/bloc/habit_attendance_bloc.dart';
import 'package:habittracker/features/habit_attendance/presentation/bloc/habit_attendance_event.dart';
import 'package:habittracker/features/habit_attendance/presentation/bloc/habit_attendance_state.dart';
import 'package:habittracker/features/habit_attendance/usecase/get_habit_name_usecase.dart';
import 'package:habittracker/core/constants/app_strings.dart';

import '../widget/attendance_list.dart';

class HabitAttendanceScreen extends StatelessWidget {
  final int habitId;

  const HabitAttendanceScreen({super.key, required this.habitId});

  @override
  Widget build(BuildContext context) {
    final habitFuture = getIt<GetHabitNameUseCase>().call(habitId);

    return BlocProvider(
      create: (_) => getIt<HabitAttendanceBloc>()..add(LoadAttendance(habitId)),
      child: Scaffold(
        appBar: AppBar(title: const Text(AppStrings.attendance)),
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.screenBg, AppColors.primaryLight],
            ),
          ),
          child: FutureBuilder<Habit?>(
            future: habitFuture,
            builder: (context, snapshot) {
              final habitName = snapshot.data?.name;
              return BlocBuilder<HabitAttendanceBloc, HabitAttendanceState>(
                builder: (context, state) {
                  if (state.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (state.error != null) {
                    return Center(
                      child: Text(
                        state.error!,
                        style: const TextStyle(color: Colors.redAccent),
                      ),
                    );
                  }

                  return Column(
                    children: [
                      if (habitName != null)
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 24, 20, 4),
                          child: Text(
                            '${AppStrings.logFor} $habitName',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: AppColors.dark,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      if (habitName != null) const SizedBox(height: 4),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 24, 20, 8),
                        child: Text(
                          AppStrings.markActivityDescription,
                          style: const TextStyle(
                            fontSize: 15,
                            color: AppColors.muted,
                            height: 1.5,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton.icon(
                            onPressed: state.isTodayMarked
                                ? null
                                : () => context.read<HabitAttendanceBloc>().add(
                                    MarkAttendance(habitId),
                                  ),
                            icon: Icon(
                              state.isTodayMarked
                                  ? Icons.check_circle
                                  : Icons.check_circle_outline,
                            ),
                            label: Text(
                              state.isTodayMarked
                                  ? AppStrings.alreadyAccomplished
                                  : AppStrings.accomplishToday,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              disabledBackgroundColor: AppColors.muted,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      AttendanceList(attendances: state.attendances),
                    ],
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
