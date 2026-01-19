import 'package:dartz/dartz.dart';
import 'package:social_app/core/models/user_model.dart';

import '../../../../../core/errors/failures.dart';

abstract class LayoutDataSource {
  Future<Either<Failure, UserModel>> getUser( String uId);
}
