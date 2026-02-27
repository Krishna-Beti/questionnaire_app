import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:questionnaire_app/core/constants/colors.dart';

class LoaderWidget extends StatelessWidget {
  const LoaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CircularProgressIndicator(
        color: kPrimaryColor,
        strokeWidth: 1,
      ),
    );
  }
}
