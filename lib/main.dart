import 'package:bookly/Features/home/domain/entities/book_entity.dart';
import 'package:bookly/Features/home/domain/use_cases/get_featured_books_use_case.dart';
import 'package:bookly/Features/home/domain/use_cases/get_newest_books_use_case.dart';
import 'package:bookly/Features/home/presentation/managers/get_featured_books/get_featured_books_cubit.dart';
import 'package:bookly/Features/home/presentation/managers/get_newest_books/get_newest_books_cubit.dart';
import 'package:bookly/constants.dart';
import 'package:bookly/core/enums/hive_constants.dart';
import 'package:bookly/core/helpers/simple_bloc_observer.dart';
import 'package:bookly/core/services/services_locator.dart';
import 'package:bookly/core/utils/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:path_provider/path_provider.dart';

Future<Box> openHiveBox({required String name}) async {
  if (!Hive.isBoxOpen(HiveConstants.BOOKS_BOX)) {
    Hive.init((await getApplicationDocumentsDirectory()).path);
  }
  return await Hive.openBox(HiveConstants.BOOKS_BOX);
}

Future<BoxCollection> openHiveCollection({required Set<String> box}) async {
  return await BoxCollection.open(
    HiveConstants.APP_COL,
    box,
    path: (await getApplicationDocumentsDirectory()).path,
  );
}

Future<void> hiveSetup() async {
  // initializing hive
  await Hive.initFlutter();

  // registering adapters
  Hive.registerAdapter(BookEntityAdapter());

  // opening boxes
  await Hive.openBox<BookEntity>(HiveConstants.FEATURED_BOOKS_BOX);
  await Hive.openBox<BookEntity>(HiveConstants.NEWEST_BOOKS_BOX);
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  setupServiceLocator();
  Bloc.observer = SimpleBlocObserver();
  await hiveSetup();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => GetFeaturedBooksCubit(
            useCase: getIt.get<GetFeaturedBooksUseCase>(),
          )..getFeaturedBooks(),
        ),
        BlocProvider(
          create: (context) => GetNewestBooksCubit(
            useCase: getIt.get<GetNewestBooksUseCase>(),
          )..getNewestBooks(),
        ),
      ],
      child: const Bookly(),
    ),
  );
}

class Bookly extends StatelessWidget {
  const Bookly({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: AppRouter.router,
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: kPrimaryColor,
        textTheme: GoogleFonts.montserratTextTheme(ThemeData.dark().textTheme),
      ),
    );
  }
}
