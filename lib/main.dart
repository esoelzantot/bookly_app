import 'package:bookly/constants.dart';
import 'package:bookly/core/enums/hive_enums.dart';
import 'package:bookly/core/utils/app_router.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';

Box? books;
CollectionBox? booksBox;
CollectionBox? notesBox;
BoxCollection? collection;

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
  // booksBox = await openHiveBox(name: HiveEnums.BOOKS_BOX) as Box?;
  collection =
      await openHiveCollection(box: {HiveEnums.BOOKS_BOX, HiveEnums.NOTES_BOX});

  booksBox = await collection?.openBox(HiveEnums.BOOKS_BOX);
  notesBox = await collection?.openBox(HiveEnums.NOTES_BOX);
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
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
