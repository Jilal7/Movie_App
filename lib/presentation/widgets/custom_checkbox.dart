import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../helper/constant/colors_resource.dart';
import '../../helper/constant/dimensions_resource.dart';

class CustomCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool?> onChanged;
  final Color? activeColor;
  final Color? checkColor;

  const CustomCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    this.activeColor,
    this.checkColor,
  });

  @override
  Widget build(BuildContext context) {
    return Checkbox(
      value: value,
      onChanged: onChanged,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      visualDensity: VisualDensity.compact,
      activeColor: activeColor ?? ColorsResource.SECONDARY_COLOR,
      checkColor: checkColor ?? ColorsResource.PRIMARY_COLOR,
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return ColorsResource.SECONDARY_COLOR;
        }
        return ColorsResource.CHECKBOX_BACKGROUND_COLOR;
      }),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DimensionsResources.D_10.r),
        side: BorderSide.none,
      ),
      side: const BorderSide(color: Colors.transparent),
    );
  }
}
