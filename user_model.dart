import 'package:cloud_firestore/cloud_firestore.dart';

enum UserLevel { beginner, amateur, advanced, mba }

enum CareerPath {
  engineering,
  btech,
  law,
  mca,
  ca,
  medicine,
  appDev,
}

enum EngineeringBranch { cse, eee, ece, mechanical, robotics, civil }

class UserModel {
  final String uid;
  final String email;
  final String displayName;
  final String? photoUrl;
  final UserLevel? level;
  final CareerPath? careerPath;
  final EngineeringBranch? engineeringBranch;
  final int tasksCompleted;
  final int totalTasks;
  final int daysActive;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool onboardingComplete;

  const UserModel({
    required this.uid,
    required this.email,
    required this.displayName,
    this.photoUrl,
    this.level,
    this.careerPath,
    this.engineeringBranch,
    this.tasksCompleted = 0,
    this.totalTasks = 28,
    this.daysActive = 0,
    required this.createdAt,
    required this.updatedAt,
    this.onboardingComplete = false,
  });

  String get levelLabel {
    switch (level) {
      case UserLevel.beginner:
        return 'Beginner';
      case UserLevel.amateur:
        return 'Amateur';
      case UserLevel.advanced:
        return 'Advanced';
      case UserLevel.mba:
        return 'MBA';
      default:
        return 'Not Set';
    }
  }

  String get careerPathLabel {
    switch (careerPath) {
      case CareerPath.engineering:
        return 'Engineering';
      case CareerPath.btech:
        return 'BTech';
      case CareerPath.law:
        return 'Law';
      case CareerPath.mca:
        return 'MCA';
      case CareerPath.ca:
        return 'CA';
      case CareerPath.medicine:
        return 'Medicine';
      case CareerPath.appDev:
        return 'App Development';
      default:
        return 'Not Set';
    }
  }

  String get branchLabel {
    switch (engineeringBranch) {
      case EngineeringBranch.cse:
        return 'Computer Science (CSE)';
      case EngineeringBranch.eee:
        return 'Electrical Engineering (EEE)';
      case EngineeringBranch.ece:
        return 'Electronics & Communication (ECE)';
      case EngineeringBranch.mechanical:
        return 'Mechanical Engineering';
      case EngineeringBranch.robotics:
        return 'Robotics Engineering';
      case EngineeringBranch.civil:
        return 'Civil Engineering';
      default:
        return '';
    }
  }

  double get progressPercentage =>
      totalTasks > 0 ? (tasksCompleted / totalTasks) * 100 : 0;

  String get initials {
    final parts = displayName.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return displayName.isNotEmpty ? displayName[0].toUpperCase() : 'U';
  }

  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UserModel(
      uid: doc.id,
      email: data['email'] ?? '',
      displayName: data['displayName'] ?? '',
      photoUrl: data['photoUrl'],
      level: data['level'] != null
          ? UserLevel.values.firstWhere(
              (e) => e.name == data['level'],
              orElse: () => UserLevel.beginner,
            )
          : null,
      careerPath: data['careerPath'] != null
          ? CareerPath.values.firstWhere(
              (e) => e.name == data['careerPath'],
              orElse: () => CareerPath.engineering,
            )
          : null,
      engineeringBranch: data['engineeringBranch'] != null
          ? EngineeringBranch.values.firstWhere(
              (e) => e.name == data['engineeringBranch'],
              orElse: () => EngineeringBranch.cse,
            )
          : null,
      tasksCompleted: data['tasksCompleted'] ?? 0,
      totalTasks: data['totalTasks'] ?? 28,
      daysActive: data['daysActive'] ?? 0,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      updatedAt: (data['updatedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      onboardingComplete: data['onboardingComplete'] ?? false,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'email': email,
      'displayName': displayName,
      'photoUrl': photoUrl,
      'level': level?.name,
      'careerPath': careerPath?.name,
      'engineeringBranch': engineeringBranch?.name,
      'tasksCompleted': tasksCompleted,
      'totalTasks': totalTasks,
      'daysActive': daysActive,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
      'onboardingComplete': onboardingComplete,
    };
  }

  UserModel copyWith({
    String? displayName,
    String? photoUrl,
    UserLevel? level,
    CareerPath? careerPath,
    EngineeringBranch? engineeringBranch,
    int? tasksCompleted,
    int? totalTasks,
    int? daysActive,
    bool? onboardingComplete,
  }) {
    return UserModel(
      uid: uid,
      email: email,
      displayName: displayName ?? this.displayName,
      photoUrl: photoUrl ?? this.photoUrl,
      level: level ?? this.level,
      careerPath: careerPath ?? this.careerPath,
      engineeringBranch: engineeringBranch ?? this.engineeringBranch,
      tasksCompleted: tasksCompleted ?? this.tasksCompleted,
      totalTasks: totalTasks ?? this.totalTasks,
      daysActive: daysActive ?? this.daysActive,
      createdAt: createdAt,
      updatedAt: DateTime.now(),
      onboardingComplete: onboardingComplete ?? this.onboardingComplete,
    );
  }
}
