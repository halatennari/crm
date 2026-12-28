import 'package:get_it/get_it.dart';
import '../network/api_client.dart';
import '../../features/auth/data/datasources/auth_remote_data_source.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/login.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/users/data/datasources/employee_remote_data_source.dart';
import '../../features/users/data/repositories/employee_repository_impl.dart';
import '../../features/users/domain/repositories/employee_repository.dart';
import '../../features/users/domain/usecases/get_employees.dart';
import '../../features/users/presentation/bloc/employee_bloc.dart';
import '../../features/customers/data/datasources/customer_remote_data_source.dart';
import '../../features/customers/data/repositories/customer_repository_impl.dart';
import '../../features/customers/domain/repositories/customer_repository.dart';
import '../../features/customers/domain/usecases/get_customers.dart';
import '../../features/customers/presentation/bloc/customer_bloc.dart';
import '../../features/activities/data/datasources/activity_remote_data_source.dart';
import '../../features/activities/data/repositories/activity_repository_impl.dart';
import '../../features/activities/domain/repositories/activity_repository.dart';
import '../../features/activities/domain/usecases/get_activities.dart';
import '../../features/activities/presentation/bloc/activity_bloc.dart';
import '../../features/follow_ups/data/datasources/follow_up_remote_data_source.dart';
import '../../features/follow_ups/data/repositories/follow_up_repository_impl.dart';
import '../../features/follow_ups/domain/repositories/follow_up_repository.dart';
import '../../features/follow_ups/domain/usecases/get_follow_ups.dart';
import '../../features/follow_ups/presentation/bloc/follow_up_bloc.dart';
import '../../features/deals/data/datasources/deal_remote_data_source.dart';
import '../../features/deals/data/repositories/deal_repository_impl.dart';
import '../../features/deals/domain/repositories/deal_repository.dart';
import '../../features/deals/domain/usecases/get_deals.dart';
import '../../features/deals/presentation/bloc/deal_bloc.dart';
import '../../features/contracts/data/datasources/contract_remote_data_source.dart';
import '../../features/contracts/data/repositories/contract_repository_impl.dart';
import '../../features/contracts/domain/repositories/contract_repository.dart';
import '../../features/contracts/domain/usecases/get_contracts.dart';
import '../../features/contracts/presentation/bloc/contract_bloc.dart';
import '../../features/invoices/data/datasources/invoice_remote_data_source.dart';
import '../../features/invoices/data/repositories/invoice_repository_impl.dart';
import '../../features/invoices/domain/repositories/invoice_repository.dart';
import '../../features/invoices/domain/usecases/get_invoices.dart';
import '../../features/invoices/presentation/bloc/invoice_bloc.dart';
import '../../features/payments/data/datasources/payment_remote_data_source.dart';
import '../../features/payments/data/repositories/payment_repository_impl.dart';
import '../../features/payments/domain/repositories/payment_repository.dart';
import '../../features/payments/domain/usecases/get_payments.dart';
import '../../features/payments/presentation/bloc/payment_bloc.dart';
import '../../features/notifications/data/datasources/app_notification_remote_data_source.dart';
import '../../features/notifications/data/repositories/app_notification_repository_impl.dart';
import '../../features/notifications/domain/repositories/app_notification_repository.dart';
import '../../features/notifications/domain/usecases/get_app_notifications.dart';
import '../../features/notifications/presentation/bloc/app_notification_bloc.dart';
import '../../features/dashboard/data/datasources/dashboard_stat_remote_data_source.dart';
import '../../features/dashboard/data/repositories/dashboard_stat_repository_impl.dart';
import '../../features/dashboard/domain/repositories/dashboard_stat_repository.dart';
import '../../features/dashboard/domain/usecases/get_dashboard_stats.dart';
import '../../features/dashboard/presentation/bloc/dashboard_stat_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  sl.registerLazySingleton(() => createDio());

  // auth
  sl.registerLazySingleton(() => AuthRemoteDataSource(sl()));
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl()));
  sl.registerLazySingleton(() => Login(sl()));
  sl.registerFactory(() => AuthBloc(sl()));

  // users
  sl.registerLazySingleton(() => EmployeeRemoteDataSource(sl()));
  sl.registerLazySingleton<EmployeeRepository>(() => EmployeeRepositoryImpl(sl()));
  sl.registerLazySingleton(() => GetEmployees(sl()));
  sl.registerFactory(() => EmployeeBloc(sl()));
  // customers
  sl.registerLazySingleton(() => CustomerRemoteDataSource(sl()));
  sl.registerLazySingleton<CustomerRepository>(() => CustomerRepositoryImpl(sl()));
  sl.registerLazySingleton(() => GetCustomers(sl()));
  sl.registerFactory(() => CustomerBloc(sl()));
  // activities
  sl.registerLazySingleton(() => ActivityRemoteDataSource(sl()));
  sl.registerLazySingleton<ActivityRepository>(() => ActivityRepositoryImpl(sl()));
  sl.registerLazySingleton(() => GetActivities(sl()));
  sl.registerFactory(() => ActivityBloc(sl()));
  // follow_ups
  sl.registerLazySingleton(() => FollowUpRemoteDataSource(sl()));
  sl.registerLazySingleton<FollowUpRepository>(() => FollowUpRepositoryImpl(sl()));
  sl.registerLazySingleton(() => GetFollowUps(sl()));
  sl.registerFactory(() => FollowUpBloc(sl()));
  // deals
  sl.registerLazySingleton(() => DealRemoteDataSource(sl()));
  sl.registerLazySingleton<DealRepository>(() => DealRepositoryImpl(sl()));
  sl.registerLazySingleton(() => GetDeals(sl()));
  sl.registerFactory(() => DealBloc(sl()));
  // contracts
  sl.registerLazySingleton(() => ContractRemoteDataSource(sl()));
  sl.registerLazySingleton<ContractRepository>(() => ContractRepositoryImpl(sl()));
  sl.registerLazySingleton(() => GetContracts(sl()));
  sl.registerFactory(() => ContractBloc(sl()));
  // invoices
  sl.registerLazySingleton(() => InvoiceRemoteDataSource(sl()));
  sl.registerLazySingleton<InvoiceRepository>(() => InvoiceRepositoryImpl(sl()));
  sl.registerLazySingleton(() => GetInvoices(sl()));
  sl.registerFactory(() => InvoiceBloc(sl()));
  // payments
  sl.registerLazySingleton(() => PaymentRemoteDataSource(sl()));
  sl.registerLazySingleton<PaymentRepository>(() => PaymentRepositoryImpl(sl()));
  sl.registerLazySingleton(() => GetPayments(sl()));
  sl.registerFactory(() => PaymentBloc(sl()));
  // notifications
  sl.registerLazySingleton(() => AppNotificationRemoteDataSource(sl()));
  sl.registerLazySingleton<AppNotificationRepository>(() => AppNotificationRepositoryImpl(sl()));
  sl.registerLazySingleton(() => GetAppNotifications(sl()));
  sl.registerFactory(() => AppNotificationBloc(sl()));
  // dashboard
  sl.registerLazySingleton(() => DashboardStatRemoteDataSource(sl()));
  sl.registerLazySingleton<DashboardStatRepository>(() => DashboardStatRepositoryImpl(sl()));
  sl.registerLazySingleton(() => GetDashboardStats(sl()));
  sl.registerFactory(() => DashboardStatBloc(sl()));
}