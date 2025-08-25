import 'package:task11/helper/constant/dimensions_resource.dart';

extension RuntimeExtension on int {
  String toRuntimeString() {
    final hours = this ~/ DimensionsResources.INT_60;
    final minutes = this % DimensionsResources.INT_60;
    return "${hours}h ${minutes}min";
  }
}
