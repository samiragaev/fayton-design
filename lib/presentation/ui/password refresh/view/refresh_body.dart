import 'package:flutter/material.dart';

class RefreshBody extends StatelessWidget {
  const RefreshBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Column(
          children: [
            Text('Şifrəni yenilə')
          ],
        )
      ),
    );
  }
}