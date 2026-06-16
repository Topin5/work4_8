import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lesson4_8/logic/news_event.dart';
import 'package:lesson4_8/logic/news_state.dart';
import 'package:lesson4_8/model/model_news.dart';
import 'package:lesson4_8/model/service/service_news.dart';

class NewsBloc extends Bloc<NewsEvent, NewsState>{
  final NewsApi newsApi;


  NewsBloc({required this.newsApi}) :super(NewsInitial()){
    on<FetchNewsEvent>(_onFetchNews);
    on<RefreshNewsEvent>(_onRefresh);
    on<RetryNewsEvent>(_onRetry);
  }

  Future<void> _onFetchNews(FetchNewsEvent event, Emitter<NewsState> emit)async{
    emit(NewsLoading());
    try{
      final newsData = await newsApi.fetchNews('');
      emit(NewsLoaded(newsData: newsData, lastUpdated: DateTime.now()));
    }
    catch (e){
      debugPrint('Fetch news error $e');

      emit(NewsError(errorMessage: e.toString()));

    }
  }
  Future<void> _onRefresh(RefreshNewsEvent event, Emitter<NewsState> emit)async{
    final current = state;
    if(current is NewsLoaded){
      emit(current.copyWith(isRefreshing: true));
      try{
        final fresh = await newsApi.fetchNews('');
        final merged = _mergedByKey(current.newsData.results, fresh.results);
        final updated = ModelNews(results: merged);
        emit(current.copyWith(
          newsData: updated,
          lastUpdated: DateTime.now(),
          isRefreshing: false
        ));
      }catch (_){emit(current.copyWith(isRefreshing: false));}
    }else{add(FetchNewsEvent());}
  }
  Future<void> _onRetry(RetryNewsEvent event, Emitter<NewsState> emit)async{
    add(FetchNewsEvent());
  }
  List<Results> _mergedByKey(List<Results> oldList, List<Results> newList){
    final map ={for (final r in oldList) r.article_id: r};
    for(final r in newList){
      map[r.article_id] = r;
    }
    return map.values.toList();
  }
}