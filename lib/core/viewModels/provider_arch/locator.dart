import 'package:beauty_connect_vendor/core/viewModels/analytics_vm.dart';
import 'package:beauty_connect_vendor/core/viewModels/auth_vm/auth_vm.dart';
import 'package:beauty_connect_vendor/core/viewModels/chat_vm/chat_vm.dart';
import 'package:beauty_connect_vendor/core/viewModels/review_vm/review_vm.dart';
import 'package:beauty_connect_vendor/core/viewModels/services_vm/service_api_vm.dart';

import 'package:get_it/get_it.dart';

GetIt locator = GetIt.instance;

void initializedLocator() {
  locator.registerLazySingleton(() => AnalyticsViewModel());
  locator.registerLazySingleton(() => AnalyticsApiVm());
  locator.registerLazySingleton(() => FileUploadVm());
  locator.registerLazySingleton(() => AuthViewModel());
  locator.registerLazySingleton(() => ServiceApiVm());
  locator.registerLazySingleton(() => ReviewVm());
  locator.registerLazySingleton(() => ActivitiesVm());
  locator.registerLazySingleton(() => ChatViewModel());
  locator.registerLazySingleton(() => OutgoingAndIncomingMessageVm());
}
