import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lesson4_8/go_router.dart';
import 'package:lesson4_8/logic/news_bloc.dart';
import 'package:lesson4_8/model/service/service_news.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_)=> NewsBloc(newsApi: NewsApi()),
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        routerConfig: appRouter,
      ),
      
      );
    
    }
}