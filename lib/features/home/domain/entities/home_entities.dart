import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String name;
  final String role;
  final String location;
  final String avatarUrl;
  final String employeeId;

  const UserEntity({
    required this.name,
    required this.role,
    required this.location,
    required this.avatarUrl,
    required this.employeeId,
  });

  @override
  List<Object?> get props => [name, role, location, avatarUrl, employeeId];
}

class AttendanceEntity extends Equatable {
  final double percentage;
  final int total;
  final int present;
  final int absent;
  final String date;

  const AttendanceEntity({
    required this.percentage,
    required this.total,
    required this.present,
    required this.absent,
    required this.date,
  });

  @override
  List<Object?> get props => [percentage, total, present, absent, date];
}

class ActionEntity extends Equatable {
  final String title;
  final String personName;
  final String personRole;
  final String status;
  final String detailTitle;
  final String detailSubtitle;
  final String? amount;
  final String avatarUrl;

  const ActionEntity({
    required this.title,
    required this.personName,
    required this.personRole,
    required this.status,
    required this.detailTitle,
    required this.detailSubtitle,
    this.amount,
    required this.avatarUrl,
  });

  @override
  List<Object?> get props => [
    title,
    personName,
    personRole,
    status,
    detailTitle,
    detailSubtitle,
    amount,
    avatarUrl,
  ];
}

class MilestoneEntity extends Equatable {
  final String title;
  final String id;
  final String category;
  final String tag;
  final String timeStart;
  final String timeEnd;
  final List<String> avatars;
  final int extraAvatars;

  const MilestoneEntity({
    required this.title,
    required this.id,
    required this.category,
    required this.tag,
    required this.timeStart,
    required this.timeEnd,
    required this.avatars,
    required this.extraAvatars,
  });

  @override
  List<Object?> get props => [
    title,
    id,
    category,
    tag,
    timeStart,
    timeEnd,
    avatars,
    extraAvatars,
  ];
}

class BirthdayEntity extends Equatable {
  final String name;
  final String date;
  final String avatarUrl;

  const BirthdayEntity({
    required this.name,
    required this.date,
    required this.avatarUrl,
  });

  @override
  List<Object?> get props => [name, date, avatarUrl];
}
