import 'package:fayton_design/presentation/core/constants/app_strings.dart';
import 'package:flutter/material.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({super.key, required this.fullName});

  final String fullName;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Text(
          fullName.isEmpty
              ? AppStrings.homeGreeting
              : '${AppStrings.homeGreeting}, $fullName',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
