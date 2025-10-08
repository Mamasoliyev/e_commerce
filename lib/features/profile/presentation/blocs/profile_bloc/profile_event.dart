import 'dart:io';
import 'package:equatable/equatable.dart';

abstract class ProfileEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadProfile extends ProfileEvent {
  final String uid;
  LoadProfile(this.uid);

  @override
  List<Object?> get props => [uid];
}

class UpdateProfileFields extends ProfileEvent {
  final String uid;
  final Map<String, dynamic> fields;
  UpdateProfileFields(this.uid, this.fields);

  @override
  List<Object?> get props => [uid, fields];
}

class UploadProfileImageEvent extends ProfileEvent {
  final String uid;
  final File file;
  UploadProfileImageEvent(this.uid, this.file);

  @override
  List<Object?> get props => [uid, file];
}
class LogoutEvent extends ProfileEvent {}
