import 'package:flutter/material.dart';

class Smena extends StatelessWidget {
  final TextEditingController _emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('Почта'),
        SizedBox(height: 8),
        TextField(
          controller: _emailController,
          decoration: InputDecoration(
            border: OutlineInputBorder(),
            hintText: 'Введите email',
          ),
        ),
        SizedBox(height: 16),
        ElevatedButton(onPressed: () {}, child: Text('Подтвердить')),
      ],
    );
  }
}
