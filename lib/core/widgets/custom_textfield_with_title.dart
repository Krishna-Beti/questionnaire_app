import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:questionnaire_app/core/constants/colors.dart';
import 'package:questionnaire_app/core/utils/responsive_manager.dart';
import 'package:questionnaire_app/core/utils/textstyles/textstyles.dart';

class CustomTextFieldWithTitle extends StatefulWidget {
  final TextEditingController controller;
  final String? hintText;
  final TextStyle? style;
  final TextInputType? keyboardType;
  final bool? enable;
  final ValueChanged<String>? onChanged;
  final EdgeInsets? contentPadding;
  final bool? autofocus;
  final VoidCallback? onTap;
  final Icon? icon;
  final TextStyle? labelTextStyle;
  final TextStyle? hintTextStyle;
  final Widget? prefixIcon;
  final FormFieldValidator<String>? validator;
  final AutovalidateMode? autoValidateMode;
  final List<TextInputFormatter>? inputFormatters;
  final FocusNode? focusNode;
  final Widget? suffixIcon;
  final bool? filled;
  final Color? fillColor;
  final int? maxLines;
  final FloatingLabelBehavior? floatingLabelBehavior;
  final InputBorder? focusedBorder;
  final InputBorder? enabledBorder;
  final InputBorder? errorBorder;
  final InputBorder? focusedErrorBorder;
  final InputBorder? disabledBorder;
  final Function()? onEditingCompleted;
  final TextCapitalization? textCapitalization;
  final bool? obscureText;
  final String? title;
  final TextStyle? titleTextStyle;
  final bool? readOnly;
  final Widget? suffix;
  final Widget? prefix;
  final BoxConstraints? suffixIconConstraints;
  final BoxConstraints? prefixIconConstraints;
  final Color? cursorColor;
  final double? cursorHeight;

  const CustomTextFieldWithTitle({
    super.key,
    required this.controller,
    this.style,
    this.keyboardType,
    this.enable,
    this.onChanged,
    this.contentPadding,
    this.onTap,
    this.icon,
    this.labelTextStyle,
    this.prefixIcon,
    this.validator,
    this.autoValidateMode,
    this.inputFormatters,
    this.focusNode,
    this.suffixIcon,
    this.filled,
    this.maxLines,
    this.fillColor,
    this.floatingLabelBehavior,
    this.hintText,
    this.hintTextStyle,
    this.focusedBorder,
    this.enabledBorder,
    this.errorBorder,
    this.focusedErrorBorder,
    this.disabledBorder,
    this.autofocus,
    this.onEditingCompleted,
    this.textCapitalization,
    this.obscureText,
    this.title,
    this.titleTextStyle,
    this.readOnly,
    this.suffix,
    this.prefix,
    this.suffixIconConstraints,
    this.prefixIconConstraints,
    this.cursorColor,
    this.cursorHeight,
  });

  @override
  CustomTextFieldWithTitleState createState() =>
      CustomTextFieldWithTitleState();
}

class CustomTextFieldWithTitleState extends State<CustomTextFieldWithTitle> {
  static OutlineInputBorder inputBorder = OutlineInputBorder(
    borderSide: BorderSide(color: kGrey.withValues(alpha: 0.5), width: 1.4),
    borderRadius: const BorderRadius.all(Radius.circular(12)),
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.title ?? "",
          style: widget.titleTextStyle ?? text14w500Black,
        ),
        SizedBox(height: 7),
        TextFormField(
          onTap: () {
            widget.onTap != null ? widget.onTap!() : null;
            setState(() {});
          },
          onTapOutside: (event) {
            setState(() {
              widget.focusNode?.unfocus();
            });
          },
          controller: widget.controller,
          autocorrect: false,
          autofocus: widget.autofocus ?? false,
          enabled: widget.enable,
          textCapitalization:
              widget.textCapitalization ?? TextCapitalization.sentences,
          cursorColor: widget.cursorColor ?? kPrimaryColor,
          style: widget.style ?? text16w400Black,
          cursorHeight: widget.cursorHeight ?? 17,
          textAlignVertical: TextAlignVertical.center,
          obscureText: widget.obscureText ?? false,
          autovalidateMode:
              widget.autoValidateMode ?? AutovalidateMode.onUserInteraction,
          inputFormatters: widget.inputFormatters,
          validator: widget.validator,
          focusNode: widget.focusNode,
          maxLines: widget.maxLines ?? 1,
          readOnly: widget.readOnly ?? false,
          decoration: InputDecoration(
            errorStyle: TextStyle(color: kRed),
            alignLabelWithHint: true,
            errorMaxLines: 3,
            filled: widget.filled ?? true,
            fillColor: widget.fillColor ?? kWhite,
            focusedBorder:
                widget.focusedBorder ??
                inputBorder.copyWith(
                  borderSide:
                      widget.focusNode != null && widget.focusNode!.hasFocus
                          ? BorderSide(color: kPrimaryColor)
                          : inputBorder.borderSide,
                ),
            enabledBorder: widget.enabledBorder ?? inputBorder,
            border: widget.enabledBorder ?? inputBorder,
            disabledBorder: widget.disabledBorder ?? inputBorder,
            errorBorder:
                widget.errorBorder ??
                inputBorder.copyWith(
                  borderSide: BorderSide(color: kRed, width: 1),
                ),
            focusedErrorBorder:
                widget.focusedErrorBorder ??
                inputBorder.copyWith(
                  borderSide:
                      widget.focusNode != null && widget.focusNode!.hasFocus
                          ? BorderSide(color: kRed, width: 1.5)
                          : inputBorder.borderSide,
                ),
            contentPadding:
                widget.contentPadding ??
                EdgeInsets.symmetric(
                  horizontal: ResponsiveManager.width(5),
                  vertical: ResponsiveManager.height(2),
                ),
            isDense: true,
            hintText: widget.hintText ?? '',
            floatingLabelBehavior:
                widget.floatingLabelBehavior ?? FloatingLabelBehavior.never,
            hintStyle: widget.hintTextStyle ?? text16w400Hint,
            suffixIcon: widget.suffixIcon,
            suffixIconConstraints:
                widget.suffixIconConstraints ??
                BoxConstraints.tightForFinite(
                  width: ResponsiveManager.width(10),
                ),
            prefixIcon: widget.prefixIcon,
            prefixIconConstraints: widget.prefixIconConstraints,
            suffix: widget.suffix,
            prefix: widget.prefix,
          ),
          keyboardType: widget.keyboardType,
          onEditingComplete: widget.onEditingCompleted,
          onChanged: widget.onChanged,
        ),
      ],
    );
  }
}
