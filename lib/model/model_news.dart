import 'package:equatable/equatable.dart';

class ModelNews extends Equatable{
  final List<Results> results ;

  ModelNews({required this.results});

  factory ModelNews.fromJson(Map<String, dynamic> json){
  var list = json ['results'] as List? ?? [];
  List<Results> resultsList = list.map((i)=> Results.fromJson(i)).toList();
  return ModelNews(results: resultsList);
  }

  @override
  List<Object?> get props =>[results];
}

class Results extends Equatable{
  final String article_id;
  final String link;
  final String title;
  final String description;
  final String content;
  final String pubDate;
  final String? image_url;
  final String? source_icon;

  Results({
    required this.article_id,
    required this.link,
    required this.title,
    required this.description,
    required this.content,
    required this.pubDate,
    this.image_url,
    this.source_icon
  });
  factory Results.fromJson(Map<String, dynamic> json){
    return Results(
      article_id: json['article_id'] ?? '',
      link: json['link'] ?? '', 
      title: json['title'] ?? '', 
      description: json['description'] ?? '', 
      content: json['content'] ?? '', 
      pubDate: json['pubDate'] ?? '', 
      image_url: json['image_url'], 
      source_icon: json['source_icon'] 
      );
  }
  @override 
  List<Object?> get props => [article_id, link, title, description, content, pubDate, image_url, source_icon];
}