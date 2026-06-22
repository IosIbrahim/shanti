import '../core.dart';

abstract class UseCase<Output, Params> {
  Future<Result<Output>> call(Params params);
}

/// Placeholder params for use cases that take no input.
class NoParams {
  const NoParams();
}
