abstract class EditProfileState {}

class EditProfileInitial extends EditProfileState {}

class EditProfileLoading extends EditProfileState {}

class EditProfileSuccess extends EditProfileState {}

class EditProfileError extends EditProfileState {
  final String message;
  EditProfileError(this.message);
}

class ProfileImagePickedSuccessState extends EditProfileState {}

class ProfileImagePickedErrorState extends EditProfileState {}

class CoverImagePickedSuccessState extends EditProfileState {}

class CoverImagePickedErrorState extends EditProfileState {}

class ProfileImageUploadLoadingState extends EditProfileState {}

class ProfileImageUploadSuccessState extends EditProfileState {}

class ProfileImageUploadErrorState extends EditProfileState {
  final String message;
  ProfileImageUploadErrorState(this.message);
}

class CoverImageUploadLoadingState extends EditProfileState {}

class CoverImageUploadSuccessState extends EditProfileState {}

class CoverImageUploadErrorState extends EditProfileState {
  final String message;
  CoverImageUploadErrorState(this.message);
}

class UserUpdateLoadingState extends EditProfileState {}

class UserUpdateSuccessState extends EditProfileState {}

class UserUpdateErrorState extends EditProfileState {
  final String message;
  UserUpdateErrorState(this.message);
}
