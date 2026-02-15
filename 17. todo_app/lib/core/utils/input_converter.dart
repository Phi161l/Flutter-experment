import '../error/failures.dart';
import 'package:dartz/dartz.dart';

class InputConverter {
  
  Either<Failure, String> validateNotEmpty(String input) {
    if (input.trim().isEmpty) {
      return Left(InvalidInputFailure());
    }
    return Right(input);
  }
}
