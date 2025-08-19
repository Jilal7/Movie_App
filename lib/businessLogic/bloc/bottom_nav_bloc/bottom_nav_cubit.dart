import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task11/helper/constant/dimensions_resource.dart';

class BottomNavCubit extends Cubit<int> {
  BottomNavCubit() : super(DimensionsResources.INT_0);

  void updateIndex(int index) => emit(index);
}
