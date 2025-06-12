import 'package:beauty_connect_vendor/core/apis/review/review_api.dart';
import 'package:beauty_connect_vendor/core/network/network_error.dart';
import 'package:beauty_connect_vendor/core/viewModels/provider_arch/app_state.dart';
import 'package:beauty_connect_vendor/core/viewModels/review_vm/reviews.model.dart';
import 'package:dio/dio.dart';

class ReviewVm extends BaseModel {
  final ReviewApi _api = ReviewApi();
  List<ReviewList>? _reviews = [];
  List<ReviewList>? get reviews => _reviews;
  int _emojiIndex = -1;
  int get emojiIndex => _emojiIndex;
  String? selectedFeedbackTypeDisplay;
  String? selectedFeedbackTypeValue;

  final Map<String, String> _feedbackTypes = {
    'REPORT BUG': 'REPORT_BUG',
    'COMPLAINT': 'COMPLAINT',
    'IMPROVEMENT': 'IMPROVEMENT',
  };
  final Map<String, String> _neutral = {
    'Share what went great': 'Angel',
    'Suggest an improvement': 'Good',
    'Share a complaint': 'Nice',
  };
  setSelectedFeedbackTypeDisplay(String newDisplayText, bool isNeural) {
    selectedFeedbackTypeDisplay = newDisplayText;
    selectedFeedbackTypeValue =
        !isNeural ? _feedbackTypes[newDisplayText]! : _neutral[newDisplayText];

    notifyListeners();
  }

  Map<String, String> get feedbackTypes => _feedbackTypes;
  Map<String, String> get neutralfeedbackTypes => _neutral;

  void selectedEmoji(int v) {
    _emojiIndex = v;
    notifyListeners();
  }

  Future<ApiResponse> getMyReviews(String id) async {
    try {
      setBusy(true);
      Response? response = await _api.getMyReviews(id);
      ReviewModel model = ReviewModel.fromJson(response?.data);
      _reviews = model.data?.list;
      print(response);

      setBusy(false);
      return ApiResponse(
        message: 'Reviews available',
        data: _reviews,
        statusCode: 0,
        isSuccess: true,
      );
    } catch (e) {
      print(e);
      setBusy(false);
      return ApiResponse(
        message: e.toString(),
        data: _reviews,
        statusCode: 1,
        isSuccess: false,
      );
    }
  }

  Future<ApiResponse> sendFeedBack(
      String? type, int rate, String? message) async {
    try {
      setBusy(true);
      await _api.sendFeedback(type, rate, message);
      setBusy(false);
      return ApiResponse(
        message: 'We have received your feedback',
        isSuccess: true,
        statusCode: 0,
      );
    } catch (e) {
      setBusy(false);
      return ApiResponse(
          message: e.toString(), isSuccess: false, statusCode: 1);
    }
  }

  Future<ApiResponse> getBusinessReviews(String id) async {
    try {
      print(id);
      setBusy(true);
      Response? response = await _api.getBusinessReviews(id);
      ReviewModel model = ReviewModel.fromJson(response?.data);
      _reviews = model.data?.list;
      print(response);

      setBusy(false);
      return ApiResponse(
        message: 'Reviews available',
        data: _reviews,
        statusCode: 0,
        isSuccess: true,
      );
    } catch (e) {
      print(e);
      setBusy(false);
      return ApiResponse(
        message: e.toString(),
        data: _reviews,
        statusCode: 1,
        isSuccess: false,
      );
    }
  }
}
