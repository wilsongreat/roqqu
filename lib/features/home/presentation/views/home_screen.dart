import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:roqqu/core/resources/app_colors.dart';
import 'package:roqqu/core/resources/assets/icons.dart';
import 'package:roqqu/core/resources/assets/images.dart';
import 'package:roqqu/core/utils/gap.dart';
import 'package:roqqu/core/utils/screen_utils.dart';
import 'package:roqqu/core/widgets/text_view.dart';
import 'package:roqqu/features/home/presentation/views/copy_traders_screen.dart';
import 'package:roqqu/features/home/presentation/widgets/coin_carousel.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        height: fullHeight(context),
        width: fullWidth(context),
        child: Stack(
          children: [
            Positioned(
              top: 0,
              child: Container(
                height: 166.h,
                width: fullWidth(context),
                padding: EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0XFFC0CFFE),
                      Color(0XFFF3DFF4),
                      Color(0XFFF9D8E5),
                    ],
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 7, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.whiteColor,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Color(0XFF767680).withValues(alpha: .12),
                          width: 2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            spreadRadius: 6,
                            blurRadius: 5,
                            color: AppColors.blackColor.withValues(alpha: .02),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          TextView(text: 'Crypto', color: AppColors.blackColor),
                          Icon(Icons.keyboard_arrow_down_outlined),
                        ],
                      ),
                    ),
                    Spacer(),
                    SizedBox(
                      width: fullWidth(context) * .4,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SvgPicture.asset(
                            'assets/svg/Icon-Search.svg',
                            height: 20,
                            width: 20,
                          ),
                          SvgPicture.asset(
                            'assets/svg/headphones 1.svg',
                            height: 20,
                            width: 20,
                          ),
                          SvgPicture.asset(
                            'assets/svg/Notification icon.svg',
                            height: 20,
                            width: 20,
                          ),
                          Container(
                            padding: EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: Color(0XFF767680).withValues(alpha: .12),
                            ),
                            child: Row(
                              children: [
                                SvgPicture.asset(
                                  'assets/svg/Flag icon.svg',
                                  height: 20,
                                  width: 20,
                                ),
                                Icon(Icons.keyboard_arrow_down_outlined),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 140,
              bottom: 0,
              child: Container(
                height: fullWidth(context) * .9,
                width: fullWidth(context),
                padding: EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: AppColors.bgColor,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(25),
                    topRight: Radius.circular(25),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Gap(20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          TextView(
                            text: 'Your GBP Balance',
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: AppColors.greyColor,
                          ),
                          Gap(10),
                          Icon(
                            Icons.remove_red_eye_outlined,
                            color: AppColors.greyColor,
                            size: 15,
                          ),
                        ],
                      ),
                      Gap(10),
                      FormattedCurrencyText(5.55),
                      Gap(20),
                      Container(
                        height: 111.h,
                        width: fullWidth(context),
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Color(0XFF20252B),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(width: 2, color: Color(0XFF262932)),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            actionWidget(
                              text: 'Deposit',
                              icon: AppIcons.depositSvg,
                            ),
                            actionWidget(text: 'Buy', icon: AppIcons.buySvg),
                            actionWidget(
                              text: 'Withdraw',
                              icon: AppIcons.withdrawSvg,
                            ),
                            actionWidget(text: 'Sell', icon: AppIcons.sellSvg),
                          ],
                        ),
                      ),
                      Container(
                        width: 77.w,
                        height: 25.h,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Color(0XFF20252B),
                          borderRadius: BorderRadius.only(
                            bottomRight: Radius.circular(10),
                            bottomLeft: Radius.circular(10),
                          ),
                          border: Border(
                            bottom: BorderSide(
                              width: 2,
                              color: Color(0XFF262932),
                            ),
                            left: BorderSide(width: 2, color: Color(0XFF262932)),
                            right: BorderSide(width: 2, color: Color(0XFF262932)),
                          ),
                        ),
                        child: TextView(
                          text: 'See more',
                          color: AppColors.blueColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Gap(20),
                      GestureDetector(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (_)=> CopyTradersScreen()));
                        },
                        child: Container(
                          height: 112.h,
                          width: fullWidth(context),
                          padding: EdgeInsets.all(1),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Color(0XFFFEC536),
                                Color(0XFF98AAFE),
                                Color(0XFF6179FA),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Container(
                            height: 110.h,
                            width: fullWidth(context),
                            clipBehavior: Clip.hardEdge,
                            padding: EdgeInsets.only(left: 16, top: 16, bottom: 0,right:0),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Color(0XFFABE2F3),
                                  Color(0XFFBDE4E5),
                                  Color(0XFFEBE9D0),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Stack(
                              clipBehavior: Clip.none,
                              children: [
                                SizedBox(
                                  width: fullWidth(context) * .65,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      TextView(
                                        text: 'Copy Trading',
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.blackColor,
                                      ),
                                      TextView(
                                        text:
                                        'Discover our latest feature. Follow and watch the PRO traders closely and win like a PRO! We are rooting for you!',
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.blackColor,
                                      ),
                                    ],
                                  ),
                                ),
                                Positioned(
                                    bottom: 0,
                                    right: 0,
                                    child: Image.asset(AppImages.crownImg))
                              ],
                            ),
                          ),
                        ),
                      ),
                      Gap(20),
                      Align(
                        alignment: Alignment.topLeft,
                          child: TextView(text: 'Stay Updated ', fontSize: 14,fontWeight: FontWeight.w700,color: AppColors.greyColor,)),
                      Gap(20),
                      DelistingCoinsCarousel(),
                      Gap(20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TextView(text: 'Listed Coins', fontSize: 14,fontWeight: FontWeight.w700,color: AppColors.greyColor,),
                          TextView(text: 'See all', fontSize: 12,fontWeight: FontWeight.w800,color: AppColors.blueColor,),
                        ],
                      ),
                      Gap(20),
                      Container(
                        width: fullWidth(context),
                        decoration: BoxDecoration(
                          color: AppColors.blackContColor,
                          border: Border.all(color: AppColors.blackContBorderColor),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        alignment: Alignment.topCenter,
                        child:ListView.separated(
                          physics: NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                            itemBuilder: (c,i){
                          return Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16,vertical: 16),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SvgPicture.asset(AppIcons.cryptoSvg),
                                Gap(10),
                                SizedBox(
                                  width: fullWidth(context) * .7,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          TextView(text: 'Bitcoin', fontSize: 14,fontWeight: FontWeight.w700,),
                                          TextView(text: 'BTC', fontSize: 14,fontWeight: FontWeight.w700,)

                                        ],
                                      ),
                                      Column(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment: CrossAxisAlignment.end,
                                        children: [
                                          TextView(text: r'$22,840', fontSize: 14,fontWeight: FontWeight.w700,),
                                          TextView(text: '-0.61%', fontSize: 12,fontWeight: FontWeight.w700,color: AppColors.redColor,),

                                        ],
                                      )

                                    ],
                                  ),
                                )

                              ],
                            ),
                          );
                        }, separatorBuilder: (c,i){
                          return Divider(color: AppColors.blackContBorderColor,);
                        }, itemCount: 6)
                      )
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }



  Widget actionWidget({String? icon, text}) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: AppColors.bgColor,
            shape: BoxShape.circle,
          ),
          padding: EdgeInsets.all(15),
          child: SvgPicture.asset(icon!),
        ),
        Gap(10),
        TextView(text: text, fontSize: 13, color: AppColors.greyColor),
      ],
    );
  }
}



class FormattedCurrencyText extends StatelessWidget {
  final double value;

  const FormattedCurrencyText(this.value, {super.key});

  @override
  Widget build(BuildContext context) {
    final formatter = NumberFormat.currency(
      locale: 'en_GB',
      symbol: '£',
      decimalDigits: 2,
    );

    final formatted = formatter.format(value);
    final parts = formatted.split('.');

    return RichText(
      text: TextSpan(
        style: GoogleFonts.encodeSans(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 35,
        ),
        children: [
          TextSpan(text: parts[0]),
          TextSpan(
            text: '.${parts[1]}',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
