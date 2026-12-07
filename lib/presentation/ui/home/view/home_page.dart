import 'package:fayton_design/presentation/core/constants/app_strings.dart';
import 'package:fayton_design/presentation/ui/home/view/home_body.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.fullName});

  final String fullName;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.homeTitle),
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(child: HomeBody(fullName: fullName)),
    );
  }
}
