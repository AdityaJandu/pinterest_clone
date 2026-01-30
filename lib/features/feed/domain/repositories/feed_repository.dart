import '../entities/pin.dart';

abstract class FeedRepository {
  Future<List<Pin>> getFeed();
  Future<List<Pin>> searchPins(String query);
}
