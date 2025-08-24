import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'login_widget.dart' show LoginWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:hive/hive.dart';

part 'login_model.g.dart';

class LoginModel extends FlutterFlowModel<LoginWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();

  // State field(s) for Email/Username TextField
  FocusNode? emailFocusNode;
  TextEditingController? emailTextController;
  String? Function(BuildContext, String?)? emailValidator;

  // State field(s) for Password TextField
  FocusNode? passwordFocusNode;
  TextEditingController? passwordTextController;
  late bool passwordVisibility;
  String? Function(BuildContext, String?)? passwordValidator;

  @override
  void initState(BuildContext context) {
    passwordVisibility = false;
  }

  @override
  void dispose() {
    emailFocusNode?.dispose();
    emailTextController?.dispose();
    passwordFocusNode?.dispose();
    passwordTextController?.dispose();
  }
}

/// User Model with enhanced functionality
@HiveType(typeId: 0)
class UserModel {
  @HiveField(0)
  final String userId;
  @HiveField(1)
  final String status;
  @HiveField(2)
  final String role;
  @HiveField(3)
  final String name;
  @HiveField(4)
  final String? profileImage;
  @HiveField(5)
  final String email;
  @HiveField(6)
  final String? businessName;
  @HiveField(7)
  final String? businessDescription;
  @HiveField(8)
  final String? businessProfileImage;

  UserModel({
    required this.userId,
    required this.status,
    required this.role,
    required this.name,
    this.profileImage,
    required this.email,
    this.businessName,
    this.businessDescription,
    this.businessProfileImage,
  });

  /// Creates a copy of this UserModel with updated fields
  UserModel copyWith({
    String? userId,
    String? status,
    String? role,
    String? name,
    String? profileImage,
    String? email,
    String? businessName,
    String? businessDescription,
    String? businessProfileImage,
  }) {
    return UserModel(
      userId: userId ?? this.userId,
      status: status ?? this.status,
      role: role ?? this.role,
      name: name ?? this.name,
      profileImage: profileImage ?? this.profileImage,
      email: email ?? this.email,
      businessName: businessName ?? this.businessName,
      businessDescription: businessDescription ?? this.businessDescription,
      businessProfileImage: businessProfileImage ?? this.businessProfileImage,
    );
  }

  /// Creates a UserModel from JSON data
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      userId: json['user_id'] ?? '',
      status: json['status'] ?? '',
      role: json['role'] ?? '',
      name: json['name'] ?? '',
      profileImage: json['profile_image'],
      email: json['email'] ?? '',
      businessName: json['business_name'],
      businessDescription: json['business_description'],
      businessProfileImage: json['business_profile_image'],
    );
  }

  /// Converts this UserModel to JSON data
  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'status': status,
      'role': role,
      'name': name,
      'profile_image': profileImage,
      'email': email,
      'business_name': businessName,
      'business_description': businessDescription,
      'business_profile_image': businessProfileImage,
    };
  }

  /// Returns true if this is a business account
  bool get isBusinessAccount => businessName?.isNotEmpty ?? false;

  /// Returns a short display name (business name if available, otherwise personal name)
  String get displayName => businessName ?? name;

  /// Returns the appropriate profile image URL
  String? get displayProfileImage =>
      isBusinessAccount ? businessProfileImage : profileImage;
}
