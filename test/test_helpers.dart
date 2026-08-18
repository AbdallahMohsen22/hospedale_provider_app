import 'package:hospedale_provider_app/core/service/api_client.dart';
import 'package:hospedale_provider_app/features/auth/login/data/repo/login_repo.dart';
import 'package:hospedale_provider_app/features/chat/data/repos/chat_repo.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/data/repo/doctor_patients_repo.dart';
import 'package:hospedale_provider_app/features/notifications/data/repo/notifications_repo.dart';
import 'package:hospedale_provider_app/features/settings/data/repo/settings_repo.dart';
import 'package:mocktail/mocktail.dart';

// Mocks
class MockLoginRepo extends Mock implements LoginRepo {}
class MockNotificationsRepo extends Mock implements NotificationsRepo {}
class MockSettingsRepo extends Mock implements SettingsRepo {}
class MockChatRepo extends Mock implements ChatRepo {}
class MockDoctorPatientsRepo extends Mock implements DoctorPatientsRepo {}
class MockApiClient extends Mock implements ApiClient {}

// Generic Mocks for data models if needed
// class MockLoginResponseModel extends Mock implements LoginResponseModel {}
