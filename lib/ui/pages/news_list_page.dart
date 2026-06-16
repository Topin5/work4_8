import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lesson4_8/logic/news_bloc.dart';
import 'package:lesson4_8/logic/news_event.dart';
import 'package:lesson4_8/logic/news_state.dart';
import 'package:lesson4_8/ui/pages/no_wifi.dart';

class NewsListPage extends StatelessWidget {
  const NewsListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<NewsBloc, NewsState>(
      listenWhen: (prev,curr){
        final wasLoaded = prev is NewsLoaded;
        final isError = curr is NewsError;
        return wasLoaded && isError;
      },
      listener: (context, state) {
        if(state is NewsError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.errorMessage))
          );
        }
      },
      child: BlocBuilder<NewsBloc, NewsState>(
        builder: (context, state){
          if(state is NewsInitial){
            context.read<NewsBloc>().add(FetchNewsEvent());
            return _CenteredLoader();
          }
          if(state is NewsLoading){
            return _CenteredLoader();
          }
          if(state is NewsError){
            return NoConextion(onRetry: ()=>
            context.read<NewsBloc>().add(RetryNewsEvent())
            );
          }
          if(state is NewsLoaded){
            final items = state.newsData.results;
            if(items.isEmpty){
              return _EmptyView(
                onRefresh: () => context.read<NewsBloc>().add(RefreshNewsEvent()),
              );
            }
            return RefreshIndicator(
              onRefresh: ()async {
                context.read<NewsBloc>().add(RefreshNewsEvent());
              },
              child: ListView.builder(
                physics: AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.symmetric(vertical: 8),
                itemCount: items.length,
                itemBuilder: (context, index){
                  final r =items[index];
                  return ListTile(
                 
                    key: ValueKey(r.article_id.isNotEmpty ? r.article_id : r.link),
                    leading: (r.image_url != null && r.image_url!.isNotEmpty)
                     ? ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: Image.network(
                        r.image_url!,
                        width: 56,
                        height: 56,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                        width: 56,
                        height: 56,
                        color: Theme.of(context).colorScheme.surfaceDim,
                        child: const Icon(Icons.image, size: 24),
            ),
          ),
        )
      : Container(
          width: 56,
          height: 56,
          color: Theme.of(context).colorScheme.surfaceDim,
          child: const Icon(Icons.image, size: 24),
        ),
                    title: Text(                    
                      r.title.isNotEmpty ? r.title : 'без заголовка',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Text(
                      _formatPubDate(r.pubDate),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    onTap: (){
                      final id = r.article_id.isNotEmpty ? r.article_id : Uri.encodeComponent(r.link);
                      context.pushNamed(
                        'detail',
                        pathParameters: {'id': id},
                        extra: r,
                      );
                    },
                  );
                }
              )  
            );
          }
          return SizedBox.shrink();
        }
      )
    )
    );
  }
  String _formatPubDate(String raw){
    try{
      final normalized = raw.contains('T') ? raw : raw.replaceFirst('', 'T');
      final dt = DateTime.parse(normalized);
      String two (int v) => v.toString().padLeft(2, '0');
      return '${two(dt.hour)}.${two(dt.minute)}';
    }catch (_){
      return raw;
    }
    
  }  
}
class _EmptyView extends StatelessWidget {
  final VoidCallback onRefresh;
  const _EmptyView({required this.onRefresh});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
       onRefresh: ()async => onRefresh(),
       child: ListView(
        physics:  AlwaysScrollableScrollPhysics(),
        children: [
          SizedBox(height: 400,),
          Center(child: Text('ничего не найдено'))
        ],
      ), 
     );
  }
}

class _CenteredLoader extends StatelessWidget {
  const _CenteredLoader();

  @override
  Widget build(BuildContext context) {
    return Center(child: CircularProgressIndicator());
    
  }
}