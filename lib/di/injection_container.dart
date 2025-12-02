import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

// Core
import '../core/network/api_client.dart';
import '../core/network/network_info.dart';
import '../core/utils/constants.dart';

// Feature: Authentication
import '../features/authentication/data/datasources/auth_local_datasource.dart';
import '../features/authentication/data/datasources/auth_remote_datasource.dart';
import '../features/authentication/data/repositories/auth_repository_impl.dart';
import '../features/authentication/domain/repositories/auth_repository.dart';
import '../features/authentication/domain/usecases/check_auth_status_usecase.dart';
import '../features/authentication/domain/usecases/login_usecase.dart';
import '../features/authentication/domain/usecases/logout_usecase.dart';
import '../features/authentication/presentation/bloc/auth_bloc.dart';

// Feature: Consultation
import '../features/consultation/data/datasources/consultation_local_datasource.dart';
import '../features/consultation/data/repositories/consultation_repository_impl.dart';
import '../features/consultation/domain/repositories/consultation_repository.dart';
import '../features/consultation/domain/usecases/get_epreuve_by_id_usecase.dart';
import '../features/consultation/domain/usecases/get_epreuves_usecase.dart';
import '../features/consultation/domain/usecases/get_filieres_usecase.dart';
import '../features/consultation/domain/usecases/get_matieres_usecase.dart';
import '../features/consultation/domain/usecases/get_niveaux_usecase.dart';
import '../features/consultation/domain/usecases/get_sessions_usecase.dart';
import '../features/consultation/domain/usecases/search_epreuves_usecase.dart';
import '../features/consultation/presentation/bloc/consultation_bloc.dart';

// Feature: Epreuve Management
import '../features/epreuve_management/data/datasources/epreuve_management_datasource.dart';
import '../features/epreuve_management/data/repositories/epreuve_management_repository_impl.dart';
import '../features/epreuve_management/domain/repositories/epreuve_management_repository.dart';
import '../features/epreuve_management/domain/usecases/check_validation_status_usecase.dart';
import '../features/epreuve_management/domain/usecases/generate_pdf_preview_usecase.dart';
import '../features/epreuve_management/domain/usecases/get_pending_epreuves_usecase.dart';
import '../features/epreuve_management/domain/usecases/scan_document_usecase.dart';
import '../features/epreuve_management/domain/usecases/upload_epreuve_usecase.dart';
import '../features/epreuve_management/presentation/bloc/upload/upload_bloc.dart';

final sl = GetIt.instance;

/// Initialise toutes les dépendances de l'application
Future<void> initializeDependencies() async {
  // ===============================================
  // Core
  // ===============================================

  // HTTP Client
  sl.registerLazySingleton<http.Client>(() => http.Client());

  // Network
  sl.registerLazySingleton<ApiClient>(
    () => ApiClient(client: sl(), baseUrl: AppConstants.apiBaseUrl),
  );
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl());

  // Image Picker
  sl.registerLazySingleton<ImagePicker>(() => ImagePicker());

  // ===============================================
  // Feature: Authentication
  // ===============================================

  // DataSources
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(),
  );

  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(),
  );

  // Repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(localDataSource: sl(), remoteDataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  sl.registerLazySingleton(() => LogoutUseCase(sl()));
  sl.registerLazySingleton(() => CheckAuthStatusUseCase(sl()));

  // BLoC
  sl.registerFactory(
    () => AuthBloc(
      loginUseCase: sl(),
      logoutUseCase: sl(),
      checkAuthStatusUseCase: sl(),
    ),
  );

  // ===============================================
  // Feature: Consultation
  // ===============================================

  // DataSources
  sl.registerLazySingleton<ConsultationLocalDataSource>(
    () => ConsultationLocalDataSourceImpl(),
  );

  // Repository
  sl.registerLazySingleton<ConsultationRepository>(
    () => ConsultationRepositoryImpl(localDataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => GetNiveauxUseCase(sl()));
  sl.registerLazySingleton(() => GetFilieresUseCase(sl()));
  sl.registerLazySingleton(() => GetMatieresUseCase(sl()));
  sl.registerLazySingleton(() => GetSessionsUseCase(sl()));
  sl.registerLazySingleton(() => GetEpreuvesUseCase(sl()));
  sl.registerLazySingleton(() => SearchEpreuvesUseCase(sl()));
  sl.registerLazySingleton(() => GetEpreuveByIdUseCase(sl()));

  // BLoC
  sl.registerFactory(
    () => ConsultationBloc(
      getNiveauxUseCase: sl(),
      getFilieresUseCase: sl(),
      getMatieresUseCase: sl(),
      getSessionsUseCase: sl(),
      getEpreuvesUseCase: sl(),
      searchEpreuvesUseCase: sl(),
      getEpreuveByIdUseCase: sl(),
    ),
  );

  // ===============================================
  // Feature: Epreuve Management
  // ===============================================

  // DataSources
  sl.registerLazySingleton<EpreuveManagementDataSource>(
    () => EpreuveManagementDataSourceImpl(imagePicker: sl()),
  );

  // Repository
  sl.registerLazySingleton<EpreuveManagementRepository>(
    () => EpreuveManagementRepositoryImpl(dataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => ScanDocumentUseCase(sl()));
  sl.registerLazySingleton(() => UploadEpreuveUseCase(sl()));
  sl.registerLazySingleton(() => GeneratePdfPreviewUseCase(sl()));
  sl.registerLazySingleton(() => CheckValidationStatusUseCase(sl()));
  sl.registerLazySingleton(() => GetPendingEpreuvesUseCase(sl()));

  // BLoC
  sl.registerFactory(
    () => UploadBloc(
      scanDocumentUseCase: sl(),
      uploadEpreuveUseCase: sl(),
      generatePdfPreviewUseCase: sl(),
    ),
  );
}
