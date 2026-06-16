import 'package:go_router/go_router.dart';
import 'package:lesson4_8/model/model_news.dart';
import 'package:lesson4_8/ui/pages/news_datail_page.dart';
import 'package:lesson4_8/ui/pages/news_list_page.dart';

final GoRouter appRouter = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => NewsListPage()
      ),
     GoRoute(
      path: 'detail/:id',
      name: 'detail',
      builder: (context, state) {
        final extra = state.extra;
        final article_id = state.pathParameters['id'] ?? '';
        if(extra is! Results){
          return NewsDatailPage(item: Results(article_id: '', link:'', title: 'not none', description: '', content: '', pubDate: ''));
        }
        return NewsDatailPage( item: extra,);
      }
      ) 
  ]
 
);