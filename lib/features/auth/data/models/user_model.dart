// ============================================
// User Model - Hive & Equatable
// ============================================

import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

// Generated file by build_runner
part 'user_model.g.dart';

@HiveType(typeId: 0)
class UserModel extends Equatable {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String fullName;

  @HiveField(2)
  final String email;

  @HiveField(3)
  final String token;

  const UserModel({
    required this.id,
    required this.fullName,
    required this.email,
    required this.token,
  });

  // JSON to Model
  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: json['id'],
        fullName: json['full_name'],
        email: json['email'],
        token: json['token'],
      );

  // Model to JSON
  Map<String, dynamic> toJson() => {
        'id': id,
        'full_name': fullName,
        'email': email,
        'token': token,
      };

  @override
  List<Object?> get props => [id, email, token];
}
