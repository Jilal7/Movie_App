import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task11/helper/constant/colors_resource.dart';
import 'package:task11/helper/constant/dimensions_resource.dart';
import 'package:task11/helper/constant/icons_resource.dart';
import 'package:task11/helper/constant/images_resource.dart';
import 'package:task11/helper/constant/strings_resource.dart';
import 'package:task11/presentation/widgets/my_app_textfield.dart';

import '../../helper/theme/fonts_family.dart';
import '../widgets/my_app_button.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  @override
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
                        StringResources.STR_TITLE_FORGET_PASSWORD,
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
                          Text(StringResources.STR_PLEASE_ENTER,
                            style: TextStyle(
                              fontFamily: AppFontFamily.FontFamily_Poppins,
                              fontSize: DimensionsResources.FONT_SIZE_MEDIUM,
                              color: ColorsResource.White_Color,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(StringResources.STR_EMIAL_LINKED,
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
                      prefixIconPath: IconResource.Icon_Email,
                    ),


                    SizedBox(height: DimensionsResources.D_8.h),
                    AppButton(
                      maximumBtnWith: DimensionsResources.D_343,
                      minimumBtnWidth: DimensionsResources.D_343,
                      maxBtnHeight: DimensionsResources.D_50,
                      minBtnHeight: DimensionsResources.D_50,
                      onClick: () {},
                      color: ColorsResource.Secondary_Color,
                      text: StringResources.STR_SIGN_UP,
                      textColor: ColorsResource.Primary_Color,
                    ),



                  ],
                ),

              ),
            ) ,


          ),
          Stack(
            alignment: Alignment.bottomCenter,
            children:[
              RichText(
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
                      text: StringResources.STR_LOG_IN,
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
            ]
            ,
          )
        ],
      ),
    );;;
  }
}
