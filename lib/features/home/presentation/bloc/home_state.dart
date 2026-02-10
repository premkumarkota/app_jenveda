import 'package:equatable/equatable.dart';
import 'package:jenvedha_app/features/home/domain/entities/home_entities.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final UserEntity user;
  final AttendanceEntity attendance;
  final List<ActionEntity> actions;
  final List<MilestoneEntity> milestones;
  final List<BirthdayEntity> birthdays;

  const HomeLoaded({
    required this.user,
    required this.attendance,
    required this.actions,
    required this.milestones,
    required this.birthdays,
  });

  @override
  List<Object?> get props => [user, attendance, actions, milestones, birthdays];
}

class HomeError extends HomeState {
  final String message;

  const HomeError(this.message);

  @override
  List<Object?> get props => [message];
}
