import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloudinary_public/cloudinary_public.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'edit_profile_state.dart';

class EditProfileCubit extends Cubit<EditProfileState> {
  EditProfileCubit() : super(EditProfileInitial());

  static EditProfileCubit get(context) => BlocProvider.of(context);
  final String _cloudName = 'dzgdxac89';
  final String _uploadPreset = 'xkroayzf';
  File? coverImage;
  File? profileImage;
  var picker = ImagePicker();

  Future<void> getProfileImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      profileImage = File(pickedFile.path);
      emit(ProfileImagePickedSuccessState());
    } else {
      print('No image selected.');
      emit(ProfileImagePickedErrorState());
    }
  }

  Future<void> getCoverImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      coverImage = File(pickedFile.path);
      emit(CoverImagePickedSuccessState());
    } else {
      print('No image selected.');
      emit(CoverImagePickedErrorState());
    }
  }

  Future<String?> _uploadToCloudinary(File imageFile) async {
    try {
      final cloudinary = CloudinaryPublic(
        _cloudName,
        _uploadPreset,
        cache: false,
      );
      CloudinaryResponse response = await cloudinary.uploadFile(
        CloudinaryFile.fromFile(
          imageFile.path,
          resourceType: CloudinaryResourceType.Image,
        ),
      );
      return response.secureUrl;
    } catch (e) {
      print('Cloudinary upload error: $e');
      return null;
    }
  }

  void updateProfile({
    required String name,
    required String bio,
    required String uId,
  }) async {
    emit(UserUpdateLoadingState());

    String? profileUrl;
    String? coverUrl;

    try {
      if (profileImage != null) {
        profileUrl = await _uploadToCloudinary(profileImage!);
        if (profileUrl == null) throw Exception('Profile image upload failed');
      }
      if (coverImage != null) {
        coverUrl = await _uploadToCloudinary(coverImage!);
        if (coverUrl == null) throw Exception('Cover image upload failed');
      }

      await FirebaseFirestore.instance.collection('users').doc(uId).update({
        'name': name,
        'bio': bio,
        if (profileUrl != null) 'imageUrl': profileUrl,
        if (coverUrl != null) 'cover': coverUrl,
      });

      emit(UserUpdateSuccessState());
    } catch (error) {
      emit(UserUpdateErrorState(error.toString()));
    }
  }

  void uploadProfileImage({
    required String name,
    required String bio,
    required String uId,
  }) async {
    emit(ProfileImageUploadLoadingState());
    String? imageUrl = await _uploadToCloudinary(profileImage!);
    if (imageUrl != null) {
      updateUser(name: name, bio: bio, uId: uId, image: imageUrl);
      emit(ProfileImageUploadSuccessState());
    } else {
      emit(ProfileImageUploadErrorState('Cloudinary upload failed'));
    }
  }

  void uploadCoverImage({
    required String name,
    required String bio,
    required String uId,
  }) async {
    emit(CoverImageUploadLoadingState());
    String? imageUrl = await _uploadToCloudinary(coverImage!);
    if (imageUrl != null) {
      updateUser(name: name, bio: bio, uId: uId, cover: imageUrl);
      emit(CoverImageUploadSuccessState());
    } else {
      emit(CoverImageUploadErrorState('Cloudinary upload failed'));
    }
  }

  void updateUser({
    required String name,
    required String bio,
    required String uId,
    String? image,
    String? cover,
  }) {
    emit(UserUpdateLoadingState());
    FirebaseFirestore.instance
        .collection('users')
        .doc(uId)
        .update({
      'name': name,
      'bio': bio,
      if (image != null) 'imageUrl': image,
      if (cover != null) 'cover': cover,
    })
        .then((value) {
      emit(UserUpdateSuccessState());
    })
        .catchError((error) {
      emit(UserUpdateErrorState(error.toString()));
    });
  }
}
