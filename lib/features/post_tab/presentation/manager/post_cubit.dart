import 'dart:io';

import 'package:cloudinary_public/cloudinary_public.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:social_app/core/models/user_model.dart';
import 'package:social_app/features/post_tab/presentation/manager/post_state.dart';

import '../../data/data_sources/post_data_source.dart';
import '../../data/models/post_model.dart';
import '../../data/repositories/post_data_repo.dart';
import '../../domain/repositories/post_domain_repo.dart';
import '../../domain/use_cases/create_post_use_case.dart';

class PostCubit extends Cubit<PostState> {
  final PostDataSource postDataSource;

  PostCubit(this.postDataSource) : super(PostInitial());

  static PostCubit get(context) => BlocProvider.of(context);
  UserModel? userModel;

  TextEditingController textPostController = TextEditingController();
  var now = DateTime.now();
  File? postImage;
  final String cloudName = 'dzgdxac89';
  final String uploadPreset = 'xkroayzf';
  var picker = ImagePicker();

  Future<String?> _uploadToCloudinary(File imageFile) async {
    try {
      final cloudinary = CloudinaryPublic(
        cloudName,
        uploadPreset,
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

  Future<void> pickPostImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      postImage = File(pickedFile.path);
      emit(PostImagePickedSuccessState());
    } else {
      print('No image selected.');
      emit(PostImagePickedErrorState());
    }
  }

  void uploadPostImage() async {
    emit(PostImageUploadLoadingState());
    String? imageUrl = await _uploadToCloudinary(postImage!);
    if (imageUrl != null) {
      await createPost(imageUrl: imageUrl);
    } else {
      emit(PostImageUploadErrorState('Cloudinary upload failed'));
    }
  }

  Future<void> createPost({String? imageUrl}) async {
    emit(CreatePostLoadingState());
    if (userModel == null) {
      print('Warning: userModel is null. Post will be created without user data.');
    }
    PostDomainRepo postDomainRepo = PostDataRepo(postDataSource);
    CreatePostUseCase createPostUseCase = CreatePostUseCase(postDomainRepo);
    PostModel postModel = PostModel(
      name: userModel?.name,
      userImage: userModel?.imageUrl,
      postImage: imageUrl ?? postImage?.path,
      textPost: textPostController.text,
      dateTime: DateTime.now().toString(),
      id: userModel?.uId,
    );

    var result = await createPostUseCase.call(postModel);
    result.fold(
      (failure) {
        emit(CreatePostErrorState(failure.message));
      },
      (value) {
        emit(CreatePostSuccessState());
      },
    );
  }


  void removePostImage() {
    postImage = null;
    emit(RemovePostImageState());
  }

  void postUpdate() {
    emit(PostUpdateState());
  }
}

