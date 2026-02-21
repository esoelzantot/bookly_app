import 'package:bookly/Features/home/data/data_sources/local/home_local_data_source_impl.dart';
import 'package:bookly/Features/home/data/data_sources/remote/home_remote_data_source_impl.dart';
import 'package:bookly/Features/home/data/repos/home_repo_impl.dart';
import 'package:bookly/core/apis/api_services.dart';
import 'package:get_it/get_it.dart';

GetIt getIt = GetIt.instance;

void setupServiceLocator() {
  getIt.registerSingleton<ApiServices>(ApiServices());

  getIt.registerSingleton<HomeRemoteDataSourceImpl>(
    HomeRemoteDataSourceImpl(
      api: getIt.get<ApiServices>(),
    ),
  );

  getIt.registerSingleton<HomeLocalDataSourceImpl>(
    HomeLocalDataSourceImpl(),
  );

  getIt.registerSingleton<HomeRepoImpl>(
    HomeRepoImpl(
      local: getIt.get<HomeLocalDataSourceImpl>(),
      remote: getIt.get<HomeRemoteDataSourceImpl>(),
    ),
  );
}
