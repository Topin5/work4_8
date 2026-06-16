import 'package:equatable/equatable.dart';

abstract class NewsEvent extends Equatable{
  NewsEvent();

  @override 
  List<Object?> get props => [];
}

class FetchNewsEvent extends NewsEvent{}

class RefreshNewsEvent extends NewsEvent{}

class RetryNewsEvent extends NewsEvent{}