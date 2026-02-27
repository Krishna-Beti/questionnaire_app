import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:questionnaire_app/core/widgets/custom_button.dart';
import 'package:questionnaire_app/core/widgets/vertical_spacer.dart';

class NoDataWidget extends StatelessWidget {
  final String? text;
  final String? buttonText;
  final void Function()? onPressed;
  const NoDataWidget({super.key, this.text, this.buttonText, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(text ?? "No Data Found"),
          VerticalSpacer(height: 12),
          CustomButton(
            width: 150,
            btnText: buttonText ?? "Refresh",
            onPressed: onPressed,
          )
        ],
      ),
    );
  }
}
