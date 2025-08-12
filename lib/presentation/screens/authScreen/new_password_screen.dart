import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:task11/helper/constant/colors_resource.dart';
import 'package:task11/helper/constant/dimensions_resource.dart';
import 'package:task11/helper/constant/images_resource.dart';
import 'package:task11/helper/constant/strings_resource.dart';
import 'package:task11/helper/extention/string_extention.dart';
import 'package:task11/presentation/router/route_constants.dart';
import 'package:task11/presentation/widgets/custom_textfield.dart';
import '../../../businessLogic/bloc/authbloc/auth_bloc.dart';
import '../../../helper/util/validator_utils.dart';
import '../../widgets/custom_button.dart';

class NewPasswordScreen extends StatefulWidget {
  const NewPasswordScreen({super.key});

  @override
  State<NewPasswordScreen> createState() => _NewPasswordScreenState();
}

class _NewPasswordScreenState extends State<NewPasswordScreen> {
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsResource.PRIMARY_COLOR,
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.only(
                top: DimensionsResources.D_56.sp,
                left: DimensionsResources.D_16.sp,
                right: DimensionsResources.D_16.sp,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: DimensionsResources.D_79.w,
                    height: DimensionsResources.D_74.h,
                    child: Image.asset(
                      ImageResource.IMAGE_LOGO,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Center(
                    child: Text(
                      StringResources.STR_TITLE_NEW_PASSWORD,
                      style: TextStyle(
                        fontSize:
                            DimensionsResources.FONT_SIZE_2X_EXTRA_MEDIUM.sp,
                        color: ColorsResource.WHITE_COLOR,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  SizedBox(height: DimensionsResources.D_20.h),
                  SizedBox(
                    width: DimensionsResources.D_343.w,
                    height: DimensionsResources.D_90.h,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          StringResources.STR_NEW_PASSWORD_DESCRIPTION,
                          style: TextStyle(
                            fontSize: DimensionsResources.FONT_SIZE_MEDIUM.sp,
                            color: ColorsResource.WHITE_COLOR,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: DimensionsResources.D_26.h),
                  Form(
                    key: _formKey,
                    child: BlocBuilder<AuthBloc, AuthState>(
                      builder: (context, state) {
                        bool isPasswordVisible = false;
                        bool isConfirmPasswordVisible = false;
                        if (state is PasswordVisibilityChanged) {
                          isPasswordVisible = state.isPasswordVisible;
                          isConfirmPasswordVisible =
                              state.isConfirmPasswordVisible;
                        }
                        return Column(
                          children: [
                            CustomTextField(
                              controller: _passwordController,
                              hintText: StringResources.STR_PASSWORD,
                              prefixIconPath: ImageResource.ICON_LOCK,
                              isPassword: true,
                              obscureText: !isPasswordVisible,
                              validator: Validator.validatePassword,
                              toggleVisibility: () {
                                context.read<AuthBloc>().add(
                                  TogglePasswordVisibilityEvent(
                                    !isPasswordVisible,
                                  ),
                                );
                              },
                            ),
                            SizedBox(height: DimensionsResources.D_16.h),
                            CustomTextField(
                              controller: _confirmPasswordController,
                              hintText: StringResources.STR_CONFIRM_PASSWORD,
                              prefixIconPath: ImageResource.ICON_LOCK,
                              isPassword: true,
                              obscureText: !isConfirmPasswordVisible,
                              validator:
                                  (value) => value?.validateConfirmPassword(
                                    _passwordController.text,
                                  ),
                              toggleVisibility: () {
                                context.read<AuthBloc>().add(
                                  ToggleConfirmPasswordVisibilityEvent(
                                    !isConfirmPasswordVisible,
                                  ),
                                );
                              },
                            ),
                          ],
                        );
                      },
                    ),
                  ),

                  SizedBox(height: DimensionsResources.D_26.h),
                  CustomButton(
                    onClick: () {
                      if (_formKey.currentState!.validate()) {
                        context.push(PASSWORD_CHANGE_SCREEN_ROUTE);
                      }
                    },
                    text: StringResources.STR_RESET_PASSWORD,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
