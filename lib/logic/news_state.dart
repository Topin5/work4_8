import 'package:equatable/equatable.dart';
import 'package:lesson4_8/model/model_news.dart';

abstract class NewsState extends Equatable {
  NewsState();
  @override
  List<Object?> get props => [];
}
class NewsInitial extends NewsState{}

class NewsLoading extends NewsState{}

class NewsLoaded extends NewsState{
  final ModelNews newsData;
  final DateTime lastUpdated;
  final bool isRefreshing;
  NewsLoaded({
    this.isRefreshing = false,
    required this.lastUpdated,
    required this.newsData});
  NewsLoaded copyWith({
    ModelNews? newsData,
    DateTime? lastUpdated,
    bool? isRefreshing
  })  {
    return NewsLoaded(
    newsData: newsData ?? this.newsData,
    lastUpdated: lastUpdated ?? this.lastUpdated,
    isRefreshing: isRefreshing ?? this.isRefreshing
    );
  }
  @override
  List<Object?> get props => [newsData, lastUpdated, isRefreshing];

}
class NewsError extends NewsState{
  final String errorMessage;
  NewsError({required this.errorMessage});

 List<Object?> get props => [errorMessage];
}