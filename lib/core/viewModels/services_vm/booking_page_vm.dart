import 'package:beauty_connect_vendor/core/apis/services/services_api.dart';
import 'package:beauty_connect_vendor/core/network/network_error.dart';
import 'package:beauty_connect_vendor/core/viewModels/provider_arch/app_state.dart';

class BookingViewModel extends BaseModel {
  final ServicesApi _api = ServicesApi();

  DateTime get firstDay => DateTime.utc(2023);
  DateTime get lastDay => DateTime.utc(2099);
  DateTime _focusedDay = DateTime.now();
  DateTime _selectedDay = DateTime.now();
  DateTime get focusedDay => _focusedDay;
  DateTime get selectedDate => _selectedDay;

  String? _providerId;
  String? _providerName;
  String? get providerName => _providerName;
  String? get providerId => _providerId;

  DateTime dateWithTime(DateTime selectedDay) {
    DateTime now = DateTime.now();
    DateTime dateTimeWithCurrentTime = DateTime(
      selectedDay.year,
      selectedDay.month,
      selectedDay.day,
      now.hour,
      now.minute,
      now.second,
      now.millisecond,
    );
    return dateTimeWithCurrentTime;
  }

  // void addOrUpdateBookingRequest(BookingRequestBody newRequestBody) {
  //   final index = _bookingRequestBody
  //       .indexWhere((element) => element.serviceId == newRequestBody.serviceId);

  //   if (index != -1) {
  //     _bookingRequestBody[index] = newRequestBody;
  //   } else {
  //     _bookingRequestBody.add(newRequestBody);
  //   }
  // }

  // void removeService(String? serviceId) {
  //   final index = _bookingRequestBody
  //       .indexWhere((element) => element.serviceId == serviceId);
  //   if (index != -1) {
  //     _bookingRequestBody
  //         .removeWhere((element) => element.serviceId == serviceId);
  //   }
  //   _serviceSelected?.removeWhere((i) => i.serviceId == serviceId);
  //   notifyListeners();
  // }

  bool _newDate = false;
  bool get newDate => _newDate;

  set setFocusedDay(DateTime focusedDay) {
    _focusedDay = focusedDay;
    notifyListeners();
  }

  void newDatePicked(bool v) {
    _newDate = v;
    notifyListeners();
  }

  set setSelectedDay(DateTime selectedDay) {
    _selectedDay = selectedDay;
    _newDate = true;
    notifyListeners();
  }

  Future<ApiResponse> cancelBooking(String bookingId) async {
    try {
      setBusy(true);
      _api.cancelBooking(bookingId);
      setBusy(false);
      return ApiResponse(
        isSuccess: true,
        message: 'Booking successfully canceled',
        statusCode: 0,
      );
    } catch (e) {
      setBusy(false);
      return ApiResponse(
        isSuccess: false,
        message: e.toString(),
        statusCode: 1,
      );
    }
  }

  // Future<bool> getBusinessDirection(num lat, num lng) async {
  //   Uri googleMapsUrl =
  //       Uri.parse('https://www.google.com/maps/search/?api=1&query=$lat,$lng');
  //   if (await canLaunchUrl(googleMapsUrl)) {
  //     launchUrl(googleMapsUrl);
  //     return true;
  //   }
  //   return false;
  // }

  Future rescheduleBooking(String bookingId) async {
    try {
      setBusy(true);

      setBusy(false);
    } catch (e) {
      setBusy(false);
    }
  }
}
