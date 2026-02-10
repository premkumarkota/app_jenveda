import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jenvedha_app/features/home/presentation/bloc/home_event.dart';
import 'package:jenvedha_app/features/home/presentation/bloc/home_state.dart';
import 'package:jenvedha_app/features/home/domain/entities/home_entities.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(HomeInitial()) {
    on<LoadHomeData>(_onLoadHomeData);
  }

  Future<void> _onLoadHomeData(
    LoadHomeData event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoading());
    try {
      // Static data following the Domain Entities structure
      await Future.delayed(const Duration(milliseconds: 500));

      const user = UserEntity(
        name: 'Rajesh Kumar',
        role: 'Fabrication Manager',
        location: 'Hyderabad, TS',
        // Using Ramu's image as requested
        avatarUrl:
            'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=400&q=80',
        employeeId: 'EMP-2023-89',
      );

      const attendance = AttendanceEntity(
        percentage: 0.92,
        total: 200,
        present: 185,
        absent: 15,
        date: '20/12/2023',
      );

      final List<ActionEntity> actions = [
        const ActionEntity(
          title: 'Leave Action',
          personName: 'Mahesh Rekapalli',
          personRole: 'UX Designer',
          status: 'Approved',
          detailTitle: 'Sick Leave',
          detailSubtitle: '16 Sep to 18 Sep 02:59 PM',
          // Stylish artistic portrait
          avatarUrl:
              'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?auto=format&fit=crop&w=400&q=80',
        ),
        const ActionEntity(
          title: 'Claim Action',
          personName: 'Harshavardhan',
          personRole: 'UX Designer',
          status: 'Submitted',
          detailTitle: 'HRMS - CLR-2023-002523',
          detailSubtitle: '16 Sep, 02:59 PM',
          amount: '₹ 1,80,000 INR',
          // Intense portrait
          avatarUrl:
              'https://images.unsplash.com/photo-1547425260-76bcadfb4f2c?auto=format&fit=crop&w=400&q=80',
        ),
        const ActionEntity(
          title: 'Leave Action',
          personName: 'Anjali Sharma',
          personRole: 'Frontend Developer',
          status: 'Pending',
          detailTitle: 'Casual Leave',
          detailSubtitle: '20 Sep to 21 Sep 10:00 AM',
          // Professional woman smiling
          avatarUrl:
              'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?auto=format&fit=crop&w=400&q=80',
        ),
        const ActionEntity(
          title: 'Claim Action',
          personName: 'Vikram Singh',
          personRole: 'Project Manager',
          status: 'Under Review',
          detailTitle: 'Travel - CLR-2023-009842',
          detailSubtitle: '18 Sep, 11:30 AM',
          amount: '₹ 45,000 INR',
          // Professional man in tie
          avatarUrl:
              'https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?auto=format&fit=crop&w=400&q=80',
        ),
        const ActionEntity(
          title: 'Leave Action',
          personName: 'Priya Verma',
          personRole: 'HR Head',
          status: 'Approved',
          detailTitle: 'Vacation Leave',
          detailSubtitle: '25 Sep to 30 Sep 09:00 AM',
          // Friendly professional woman
          avatarUrl:
              'https://images.unsplash.com/photo-1580489944761-15a19d654956?auto=format&fit=crop&w=400&q=80',
        ),
        const ActionEntity(
          title: 'Claim Action',
          personName: 'Suresh Raina',
          personRole: 'Sales Executive',
          status: 'Paid',
          detailTitle: 'Food - CLR-2023-011243',
          detailSubtitle: '15 Sep, 08:00 PM',
          amount: '₹ 2,500 INR',
          // Man portrait
          avatarUrl:
              'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&w=400&q=80',
        ),
      ];

      final List<MilestoneEntity> milestones = [
        const MilestoneEntity(
          title: 'Pipeline - Welding',
          id: 'PR-2023-002523',
          category: 'HRMS - Pipeline',
          tag: 'Urgent',
          timeStart: '09 am',
          timeEnd: '11 am',
          avatars: [
            'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=200&q=80',
            'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=200&q=80',
            'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=200&q=80',
          ],
          extraAvatars: 12,
        ),
      ];

      final List<BirthdayEntity> birthdays = [
        const BirthdayEntity(
          name: 'Mahesh',
          date: '09 Oct',
          avatarUrl:
              'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?auto=format&fit=crop&w=400&q=80',
        ),
        const BirthdayEntity(
          name: 'Lakshmi',
          date: '19 Oct',
          avatarUrl:
              'https://images.unsplash.com/photo-1573497019940-1c28c88b4f3e?auto=format&fit=crop&w=400&q=80',
        ),
        const BirthdayEntity(
          name: 'Harsha',
          date: '21 Oct',
          avatarUrl:
              'https://images.unsplash.com/photo-1547425260-76bcadfb4f2c?auto=format&fit=crop&w=400&q=80',
        ),
        const BirthdayEntity(
          name: 'Ramu',
          date: '28 Oct',
          avatarUrl:
              'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=400&q=80',
        ),
      ];

      emit(
        HomeLoaded(
          user: user,
          attendance: attendance,
          actions: actions,
          milestones: milestones,
          birthdays: birthdays,
        ),
      );
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }
}
