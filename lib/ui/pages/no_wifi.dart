import 'package:flutter/material.dart';

class NoConextion extends StatelessWidget {
  final VoidCallback onRetry;
  const NoConextion({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(25),
        
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTg3xic8F2BA4coEC99Q8ldvwzka6o3zRidLZFS2-BGkLxlD529Lzcc_ig&s'),
            SizedBox(height: 400),
            ElevatedButton(onPressed:  onRetry    , child: Text('Try again'))
          ],
        ),),
      
    );
  }
}