import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task11/helper/constant/colors_resource.dart';
import 'package:task11/helper/constant/dimensions_resource.dart';
import 'package:task11/helper/constant/icons_resource.dart';
import 'package:task11/helper/constant/images_resource.dart';
import 'package:task11/helper/constant/strings_resource.dart';
import 'package:task11/presentation/screens/forget_password_screen.dart';
import 'package:task11/presentation/widgets/my_app_textfield.dart';

import '../../helper/theme/fonts_family.dart';
import '../widgets/my_app_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  bool _obscurePassword = true;
  bool _isChecked = false;
  TextEditingController emailController=TextEditingController();
  TextEditingController passwordController=TextEditingController();

  @override
  void dispose(){
    emailController.dispose();
    passwordController.dispose();
  }
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:ColorsResource.Primary_Color,
      body: Stack(
        children: <Widget>[
         Padding(padding: EdgeInsets.only(
             top: DimensionsResources.D_56,
         ),
           child:SingleChildScrollView(
             scrollDirection: Axis.vertical,
             child: Padding(
               padding: EdgeInsets.all(DimensionsResources.D_12.sp),
               child: Column(
                 mainAxisAlignment: MainAxisAlignment.start,
                 crossAxisAlignment: CrossAxisAlignment.start,
                 children: [
                   Container(
                     width: DimensionsResources.D_79,
                     height: DimensionsResources.D_74,
                     child: Image.asset(
                       ImageResource.Image_Logo,
                       fit: BoxFit.cover,
                     ),
                   ),
                   Center(
                     child: Text(
                       StringResources.STR_LOGIN,
                       style: TextStyle(
                         fontFamily: AppFontFamily.FontFamily_Poppins,
                         fontSize: DimensionsResources.FONT_SIZE_2X_EXTRA_MEDIUM,
                         color: ColorsResource.White_Color,
                         fontWeight: FontWeight.w600,
                       ),
                     ),
                   ),
                   SizedBox(height: DimensionsResources.D_8.sp),
                   Container(
                     width: DimensionsResources.D_343,
                     height: DimensionsResources.D_60,
                     child: Column(
                       mainAxisAlignment: MainAxisAlignment.start,
                       crossAxisAlignment: CrossAxisAlignment.start,
                       children: [
                         Text(StringResources.STR_Login_Welcome,
                           style: TextStyle(
                             fontFamily: AppFontFamily.FontFamily_Poppins,
                             fontSize: DimensionsResources.FONT_SIZE_MEDIUM,
                             color: ColorsResource.White_Color,
                             fontWeight: FontWeight.w600,
                           ),
                         ),
                         Text(StringResources.STR_LOGIN_SEE_YOU,
                           style: TextStyle(
                             fontFamily: AppFontFamily.FontFamily_Poppins,
                             fontSize: DimensionsResources.FONT_SIZE_MEDIUM,
                             color: ColorsResource.White_Color,
                             fontWeight: FontWeight.w600,
                           ),
                         )
                       ],
                     ),
                   ),
                   SizedBox(height: DimensionsResources.D_8.h,),
                   AppTextField(
                     hintText: "ali@gmail.com",
                     controller: emailController,
                     prefixIconPath: IconResource.Icon_Email,
                   ),
                   SizedBox(height: DimensionsResources.D_8.sp),
                   AppTextField(
                     hintText: "1234",
                     controller: passwordController,
                     prefixIconPath: IconResource.Icon_Lock,
                     isPassword: true,
                     obscureText: _obscurePassword,
                     toggleVisibility: () {
                       setState(() {
                         _obscurePassword = !_obscurePassword;
                       });
                     },
                   ),
                   SizedBox(height: DimensionsResources.D_8.h),

                   Row(
                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                     children: [
                       Row(
                         children: <Widget>[
                           Checkbox(
                             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(DimensionsResources.D_6.r)),
                             value: _isChecked,
                             onChanged: (bool? newValue) {
                               setState(() {
                                 _isChecked = newValue ?? false;
                               });
                             },
                             side: BorderSide(color: Colors.white),
                             checkColor: ColorsResource.Secondary_Color,
                             activeColor: Colors.white,
                           ),
                           Text(
                             StringResources.STR_REMEMBER_ME,
                             style: TextStyle(
                               fontFamily: AppFontFamily.FontFamily_Poppins,
                               fontSize: DimensionsResources.FONT_SIZE_1X_EXTRA_SMALL,
                               color: ColorsResource.White_Color,
                               fontWeight: FontWeight.w400,),
                           ),
                         ],
                       ),
                       TextButton(
                         onPressed: () {
                           Navigator.push(context,
                               MaterialPageRoute(builder: (_)=>ForgetPasswordScreen()));
                         },
                         child: Text(
                           StringResources.STR_FORGET_PASSWORD,
                           style: TextStyle(
                           fontFamily: AppFontFamily.FontFamily_Poppins,
                         fontSize: DimensionsResources.FONT_SIZE_1X_EXTRA_SMALL,
                         color: ColorsResource.Secondary_Color,
                         fontWeight: FontWeight.w500,
                           ),
                         ),
                       )
                     ],
                   ),
                   SizedBox(height: DimensionsResources.D_8.h),
                   AppButton(
                     maximumBtnWith: DimensionsResources.D_343,
                     minimumBtnWidth: DimensionsResources.D_343,
                     maxBtnHeight: DimensionsResources.D_50,
                     minBtnHeight: DimensionsResources.D_50,
                     onClick: () {},
                     color: ColorsResource.Secondary_Color,
                     text: StringResources.STR_LOG_IN,
                     textColor: ColorsResource.Primary_Color,
                   ),
                   SizedBox(height: DimensionsResources.D_8.h),
                   Row(
                     children: [
                       Expanded(
                         child: Divider(color: Colors.grey),
                       ),
                       Padding(
                         padding: EdgeInsets.symmetric(horizontal: 18.w),
                         child: Text(
                           StringResources.STR_OR,
                           style: TextStyle(
                             fontFamily: AppFontFamily.FontFamily_Poppins,
                             fontSize: DimensionsResources.FONT_SIZE_SMALL,
                             color: ColorsResource.White_Color,
                             fontWeight: FontWeight.w400,
                           ),
                         ),
                       ),
                       Expanded(
                         child: Divider(color: Colors.grey),
                       ),
                     ],
                   ),
                   SizedBox(height: DimensionsResources.D_8.h),
                   AppButton(
                     maximumBtnWith: DimensionsResources.D_343,
                     minimumBtnWidth: DimensionsResources.D_343,
                     maxBtnHeight: DimensionsResources.D_40,
                     minBtnHeight: DimensionsResources.D_40,
                     onClick: () {},
                     color: ColorsResource.White_Color,
                     text: StringResources.STR_GOOGLE,
                     textColor: ColorsResource.Primary_Color,
                     borderColor:ColorsResource.Dark_Grey ,
                     fontSize: DimensionsResources.FONT_SIZE_SMALL,
                     fontWeight: FontWeight.w400,
                     isIcon: IconResource.Icon_Google,
                   ),
                   SizedBox(height: DimensionsResources.D_8.h),
                   AppButton(
                     maximumBtnWith: DimensionsResources.D_343,
                     minimumBtnWidth: DimensionsResources.D_343,
                     maxBtnHeight: DimensionsResources.D_40,
                     minBtnHeight: DimensionsResources.D_40,
                     onClick: () {},
                     color: ColorsResource.White_Color,
                     text: StringResources.STR_FACEBO0K,
                     textColor: ColorsResource.Primary_Color,
                     borderColor:ColorsResource.Dark_Grey ,
                     fontSize: DimensionsResources.FONT_SIZE_SMALL,
                     fontWeight: FontWeight.w400,
                     isIcon: IconResource.Icon_Facebook,
                   ),
                   SizedBox(height: DimensionsResources.D_8.h),
                   AppButton(
                     maximumBtnWith: DimensionsResources.D_343,
                     minimumBtnWidth: DimensionsResources.D_343,
                     maxBtnHeight: DimensionsResources.D_40,
                     minBtnHeight: DimensionsResources.D_40,
                     onClick: () {},
                     color: ColorsResource.White_Color,
                     text: StringResources.STR_APPLE,
                     textColor: ColorsResource.Primary_Color,
                     borderColor:ColorsResource.Dark_Grey ,
                     fontSize: DimensionsResources.FONT_SIZE_SMALL,
                     fontWeight: FontWeight.w400,
                     isIcon: IconResource.Icon_Apple,
                   ),
                   SizedBox(height: DimensionsResources.D_12.sp),
                   Center(
                     child: Padding(
                       padding: EdgeInsets.only(bottom: 16.h),
                       child: RichText(
                         text: TextSpan(
                           text: StringResources.STR_DONT_HAVE_ACCOUNT,
                           style: TextStyle(
                             fontFamily: AppFontFamily.FontFamily_Poppins,
                             fontSize: DimensionsResources.FONT_SIZE_SMALL,
                             color: ColorsResource.White_Color,
                             fontWeight: FontWeight.w500,
                           ),
                           children: [
                             TextSpan(
                               text: StringResources.STR_SIGN_UP,
                           style: TextStyle(
                             fontFamily: AppFontFamily.FontFamily_Poppins,
                             fontSize: DimensionsResources.FONT_SIZE_SMALL,
                             color: ColorsResource.Secondary_Color,
                             fontWeight: FontWeight.w500,
                           ),
                             ),
                           ],
                         ),
                       ),
                     ),
                   )
                 ],
               ),
             ),
           ) ,


         )
        ],
      ),
    );
  }
}
