import 'package:dio/dio.dart';
import 'package:lesson4_8/model/model_news.dart';

class NewsApi{
  final Dio dio = Dio();
  final String api_key ='pub_7d88bc38dbc34c04a35490ccc6b6bdd8';
  final String base_url = 'https://newsdata.io/api/1/latest';

  Future<ModelNews> fetchNews(String query)async{
    final String q = query.isNotEmpty ? query : 'US tariffs';
    final  uri = Uri.parse(base_url).replace(queryParameters: {
      'apikey': api_key,
      'q': q,
      'prioritydomain': 'top'
    } );
    try{
     final response =await dio.get(uri.toString());
     if(response.data is Map<String, dynamic>){
        final Map<String, dynamic> data = response.data;
      if(data['status'] == 'success'){
        return ModelNews.fromJson(data);
      }  else{
        throw Exception(data['message'] ?.toString()
         ?? 'неизвестная ошибка');
      }
     }else{
      throw Exception('неверный формат ответа');
     }
    }on DioException catch(e){
      throw Exception('Ошибка сети: ${e.message}');
    }catch (e){
      throw Exception('Не удалось загрузить');
    }
  }
}