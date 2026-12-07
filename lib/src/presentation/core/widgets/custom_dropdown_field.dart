import 'dart:ui';

import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/app_card_container.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Reusable selector field styled like [CustomTextField] that opens a modal
/// dialog list of options.
class CustomDropdownField<T> extends StatefulWidget {
  const CustomDropdownField({
    super.key,
    required this.options,
    required this.selectedValue,
    required this.labelBuilder,
    required this.onChanged,
    this.label,
    this.isRequired = false,
    this.hintText,
    this.sheetTitle,
    this.backgroundColor,
    this.borderColor,
  });

  final List<T> options;
  final T? selectedValue;
  final String Function(T value) labelBuilder;
  final ValueChanged<T> onChanged;
  final String? label;
  final bool isRequired;
  final String? hintText;
  final String? sheetTitle;
  final Color? backgroundColor;
  final Color? borderColor;

  @override
  State<CustomDropdownField<T>> createState() => _CustomDropdownFieldState<T>();
}

class _CustomDropdownFieldState<T> extends State<CustomDropdownField<T>> {
  late final TextEditingController _controller;

  String get _displayText => widget.selectedValue != null
      ? widget.labelBuilder(widget.selectedValue as T)
      : '';

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: _displayText);
  }

  @override
  void didUpdateWidget(covariant CustomDropdownField<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    final nextText = _displayText;
    if (_controller.text != nextText) {
      _controller.text = nextText;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;

    return CustomTextField(
      controller: _controller,
      label: widget.label,
      isRequired: widget.isRequired,
      hintText: widget.hintText,
      readOnly: true,
      backgroundColor: widget.backgroundColor,
      borderColor: widget.borderColor,
      onTap: () => _openSelectorDialog(context),
      suffixWidget: SvgPicture.asset(
        AppImages.icChevronDown,
        width: 24.dp,
        height: 24.dp,
        colorFilter: ColorFilter.mode(colors.primary, BlendMode.srcIn),
      ),
    );
  }

  Future<void> _openSelectorDialog(BuildContext context) async {
    final colors = context.brandColors;
    final selected = await showDialog<T>(
      context: context,
      barrierDismissible: true,
      barrierColor: colors.primary.withValues(alpha: 0.45),
      builder: (dialogContext) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Dialog(
          backgroundColor: Colors.transparent,
          elevation: 0,
          insetPadding: EdgeInsets.symmetric(horizontal: 24.dp),
          child: AppCardContainer(
            width: double.infinity,
            padding: EdgeInsets.all(16.dp),
            borderRadius: 20.dp,
            borderColor: colors.cardBorder,
            elevation: CardElevation.medium,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (widget.sheetTitle != null) ...[
                  Text(
                    widget.sheetTitle!,
                    style: AppTypography.semiBold(context).copyWith(
                      fontSize: 15.sp,
                      height: 22 / 15,
                      color: colors.textPrimary,
                    ),
                  ),
                  Gap(8.dp),
                ],
                ConstrainedBox(
                  constraints: BoxConstraints(maxHeight: 380.dp),
                  child: ListView.separated(
                    shrinkWrap: true,
                    itemCount: widget.options.length,
                    separatorBuilder: (_, _) => Divider(
                      height: 1.dp,
                      thickness: 1.dp,
                      color: colors.paleTeal.withValues(alpha: 0.45),
                    ),
                    itemBuilder: (itemContext, index) {
                      final option = widget.options[index];
                      final isSelected = option == widget.selectedValue;
                      return InkWell(
                        onTap: () => Navigator.of(itemContext).pop(option),
                        child: Padding(
                          padding: EdgeInsetsDirectional.symmetric(
                            vertical: 10.dp,
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  widget.labelBuilder(option),
                                  style:
                                      (isSelected
                                              ? AppTypography.semiBold(context)
                                              : AppTypography.regular(context))
                                          .copyWith(
                                            fontSize: 13.sp,
                                            height: 18 / 13,
                                            color: colors.textPrimary,
                                          ),
                                ),
                              ),
                              if (isSelected)
                                Icon(
                                  Icons.check_circle,
                                  size: 18.dp,
                                  color: colors.primary,
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    if (selected != null) {
      widget.onChanged(selected);
    }
  }
}
