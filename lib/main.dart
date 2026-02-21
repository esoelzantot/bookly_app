import 'package:bookly/Features/home/domain/entities/book_entity.dart';
import 'package:bookly/constants.dart';
import 'package:bookly/core/enums/hive_enums.dart';
import 'package:bookly/core/services/services_locator.dart';
import 'package:bookly/core/utils/app_router.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:path_provider/path_provider.dart';

Future<Box> openHiveBox({required String name}) async {
  if (!Hive.isBoxOpen(HiveEnums.BOOKS_BOX)) {
    Hive.init((await getApplicationDocumentsDirectory()).path);
  }
  return await Hive.openBox(HiveEnums.BOOKS_BOX);
}

Future<BoxCollection> openHiveCollection({required Set<String> box}) async {
  return await BoxCollection.open(
    HiveEnums.APP_COL,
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
  await Hive.openBox<BookEntity>(HiveEnums.FEATURED_BOOKS_BOX);
  await Hive.openBox<BookEntity>(HiveEnums.NEWEST_BOOKS_BOX);
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  setupServiceLocator();
  await hiveSetup();
  runApp(const Bookly());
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
