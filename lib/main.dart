import 'package:exibook_app/features/books/data/datasources/book_remote_datasource.dart';
import 'package:exibook_app/features/books/domain/usecases/get_book_detail.dart';
import 'package:exibook_app/features/books/domain/usecases/get_books.dart';
import 'package:exibook_app/features/books/presentation/bloc/book_detail/book_detail_bloc.dart';
import 'package:exibook_app/features/categories/data/datasources/category_remote_datasource.dart';
import 'package:exibook_app/features/categories/domain/usecases/get_categories.dart';
import 'package:exibook_app/features/categories/domain/usecases/get_category_books.dart';
import 'package:exibook_app/features/categories/presentation/bloc/category_books/category_books_bloc.dart';
import 'package:exibook_app/features/categories/presentation/pages/category_list/categoriesPage.dart';
import 'package:exibook_app/features/navigation/presentation/bloc/navigation_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:http/http.dart' as http;

import 'assets/l10n/app_localizations.dart';
import 'features/app_bloc_observer.dart';
import 'features/books/data/repositories/book_repository_impl.dart';
import 'features/books/presentation/bloc/books_list/books_list_bloc.dart';
import 'features/categories/data/repositories/category_repository_impl.dart';
import 'features/categories/presentation/bloc/category_list/category_list_bloc.dart';
import 'features/navigation/presentation/widgets/app_navigation_bar.dart';

void main() {
  Bloc.observer = AppBlocObserver();

  runApp(AppRoot());
}

class AppRoot extends StatefulWidget {
  const AppRoot({super.key});

  @override
  State<AppRoot> createState() => _AppRootState();
}

class _AppRootState extends State<AppRoot> {
  late final http.Client _httpClient;

  @override
  void initState() {
    super.initState();
    _httpClient = http.Client(); // une seule instance réutilisée partout
  }

  @override
  void dispose() {
    _httpClient.close(); // libère les sockets proprement
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<http.Client>.value(value: _httpClient),

        RepositoryProvider<CategoryRemoteDataSource>(
          create: (ctx) =>
              CategoryRemoteDataSource(client: ctx.read<http.Client>()),
        ),

        RepositoryProvider<BookRemoteDataSource>(
          create: (ctx) =>
              BookRemoteDataSource(client: ctx.read<http.Client>()),
        ),

        RepositoryProvider(
          create: (ctx) =>
              CategoryRepositoryImpl(ctx.read<CategoryRemoteDataSource>()),
        ),
        RepositoryProvider(
          create: (ctx) => BookRepositoryImpl(ctx.read<BookRemoteDataSource>()),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => NavigationBloc()),
          BlocProvider(
            create: (context) => CategoryListBloc(
              getCategories: GetCategories(
                categoryRepository: context.read<CategoryRepositoryImpl>(),
              ),
            ),
          ),
          BlocProvider(
            create: (context) => BooksListBloc(
              getBooks: GetBooks(
                bookRepository: context.read<BookRepositoryImpl>(),
              ),
            ),
          ),
          BlocProvider(
            create: (context) => BookDetailBloc(
              getBookDetail: GetBookDetail(
                bookRepository: context.read<BookRepositoryImpl>(),
              ),
            ),
          ),
          BlocProvider(
            create: (context) => CategoryBooksBloc(
              getCategoryBooks: GetCategoryBooks(
                categoryRepository: context.read<CategoryRepositoryImpl>(),
              ),
            ),
          ),
        ],
        child: MyApp(),
      ),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return buildMaterialApp();
  }

  MaterialApp buildMaterialApp() {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
      localizationsDelegates: [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: Scaffold(
        body: CategoriesPage(),
        bottomNavigationBar: AppNavigationBar(),
      ),
    );
  }
}
