import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:roqqu/core/resources/app_colors.dart';
import 'package:roqqu/core/resources/assets/icons.dart';
import 'package:roqqu/core/utils/gap.dart';
import 'package:roqqu/core/utils/screen_utils.dart';
import 'package:roqqu/core/widgets/text_view.dart';
import 'package:roqqu/features/home/presentation/views/trading_details.dart';

class CopyTraderHomePage extends StatefulWidget {
  const CopyTraderHomePage({super.key});

  @override
  State<CopyTraderHomePage> createState() => _CopyTraderHomePageState();
}

class _CopyTraderHomePageState extends State<CopyTraderHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blackColor,
        appBar: AppBar(
          backgroundColor: AppColors.blackColor,
          elevation: 0,
          centerTitle: true,
          leading: IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(
              Icons.arrow_back_ios_rounded,
              color: AppColors.whiteColor,
            ),
          ),
          title: TextView(
            text: 'Copy trading',
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
        ),
      body: Padding(
        padding:  EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                cardWidget(
                  text: 'My dashboard',
                subText: 'View trades',
                  icon: AppIcons.dashSvg,
                  gradientColors: [
                  Color(0XFFABE2F3),
                  Color(0XFFBDE4E5),
                  Color(0XFFEBE9D0),
                ], ),
                Gap(20),
                cardWidget(
                    text: 'Become a PRO trader',
                    subText: 'Apply Now',
                    icon: AppIcons.dash2Svg,
                    gradientColors: [
                  Color(0XFFC0CFFE),
                  Color(0XFFF3DFF4),
                  Color(0XFFF9D8E5),
                ]),
              ],
            ),
            Gap(20),
            TextView(text: 'PRO Traders', fontSize: 16,fontWeight: FontWeight.w700,),
            Gap(20),
            Container(
              child: Column(
                children: [
                  GestureDetector(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (_) => TradingDetailsPage()));
                    },
                    child: Container(
                      clipBehavior: Clip.hardEdge,
                      height: 212.h,
                      width: fullWidth(context),
                      decoration: BoxDecoration(
                        color: AppColors.blackContColor,
                        border: Border.all(color: AppColors.blackContBorderColor),
                        borderRadius: BorderRadius.circular(20)
                      ),
                      child:Column(
                        children: [
                          Padding(
                           padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 10),
                            child: Row(
                              children: [
                                Stack(
                                  children: [
                                    Container(
                                      height: 50,
                                      width: 50,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        color: AppColors.deepBlueColor.withValues(alpha: .2),
                                        shape: BoxShape.circle,
                                        border: Border.all(color: AppColors.deepBlueColor),
                                      ),
                                      child: TextView(text: 'JI', fontSize: 14,fontWeight: FontWeight.w700,color: AppColors.whiteColor,),
                                    ),
                                    Positioned(
                                      right: 0,
                                        bottom: 0,
                                        child: SvgPicture.asset(AppIcons.badgeSvg))
                                  ],
                                ),
                                 Gap(10),
                                Column(
                                  children: [
                                    TextView(text: 'Jay isisou'),
                                    Row(
                                      children: [
                                        SvgPicture.asset(AppIcons.userSvg),
                                        Gap(3),
                                        TextView(text: 'Jay isisou', fontSize:  12, fontWeight: FontWeight.w400,),
                                      ],
                                    ),
                                  ],
                                ),
                                Spacer(),
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 15,vertical: 10),
                                  decoration: BoxDecoration(
                                    color: AppColors.blackColor,
                                    border: Border.all(color: AppColors.blackContBorderColor),
                                    borderRadius: BorderRadius.circular(10)
                                  ),
                                  child: TextView(text: 'Copy', fontSize: 14, fontWeight: FontWeight.w400,color: AppColors.greyColor,),
                                )
                              ],
                            ),
                          ),
                          Divider(color: AppColors.blackContBorderColor,thickness: 2,),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    TextView(text: 'ROI',color: AppColors.greyColor,),
                                    TextView(text: '+120.42%', fontSize: 14,fontWeight: FontWeight.w700,color: AppColors.greenColor,),
                                    RichText(text: TextSpan(
                                      children: [
                                       TextSpan(text: 'Total PNL:', style: TextStyle(color: AppColors.greyColor,fontWeight: FontWeight.w400)),
                                       TextSpan(text: r' $38,667.29',style: TextStyle(color: AppColors.whiteColor,fontWeight: FontWeight.w700)),
                                      ]
                                    ))
                                  ],
                                ),
                                SizedBox(
                                  height: 50,
                                  width: 100,
                                  child: ROIChart(),
                                ),
                              ],
                            ),
                          ),
                          // Divider(color: AppColors.blackContBorderColor,thickness: 2,),
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.only(left: 16.0,right: 16, bottom: 10),
                              decoration: BoxDecoration(
                                color: AppColors.blackColor,
                                border: Border(top: BorderSide(color: AppColors.blackContBorderColor)),
                                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(10), bottomRight: Radius.circular(25))
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  RichText(text: TextSpan(
                                      children: [
                                        TextSpan(text: 'Win rate:', style: TextStyle(color: AppColors.greyColor,fontWeight: FontWeight.w400)),
                                        TextSpan(text: '100%',style: TextStyle(color: AppColors.whiteColor,fontWeight: FontWeight.w700)),
                                      ]
                                  )),
                                  Row(
                                    children: [
                                      Icon(Icons.info_outline_rounded, color: AppColors.greyColor),
                                      Gap(6),
                                      RichText(text: TextSpan(
                                          children: [
                                            TextSpan(text: 'AUM:', style: TextStyle(color: AppColors.greyColor,fontWeight: FontWeight.w400)),
                                            TextSpan(text: '38,667.29',style: TextStyle(color: AppColors.whiteColor,fontWeight: FontWeight.w700)),
                                          ]
                                      )),
                                    ],
                                  )
                                ],
                              ),
                            ),
                          )

                        ],
                      ),
                    ),
                  )
                ],
              ),
            )



          ],
        ),
      )
    );
  }

  Widget  cardWidget({List<Color>? gradientColors , String? text,subText ,icon}){
    return Expanded(
      child: Container(
        height: 118.h,
        width: fullWidth(context) * 33,
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(13),
            gradient: LinearGradient(colors: gradientColors!)
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: AppColors.blackColor,
              child: SvgPicture.asset(icon),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextView(text: text!, fontSize: 12,fontWeight: FontWeight.w700,color: AppColors.blackColor,),
                    TextView(text: subText, fontSize: 12,fontWeight: FontWeight.w400,color: AppColors.blackColor,),
                  ],
                ),
                Icon(Icons.arrow_forward_ios,size: 10,color: AppColors.blackColor,)
              ],
            )
          ],
        ),
      ),
    );
  }
}


class ROIChart extends StatelessWidget {
  const ROIChart({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: ROIChartPainter(),
      child: Container(),
    );
  }
}

class ROIChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Color(0xFF00C087)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final path = Path();
    final fillPath = Path();

    // Sample data points
    final points = [
      Offset(0, size.height * 0.5),
      Offset(size.width * 0.1, size.height * 0.6),
      Offset(size.width * 0.2, size.height * 0.4),
      Offset(size.width * 0.3, size.height * 0.5),
      Offset(size.width * 0.4, size.height * 0.3),
      Offset(size.width * 0.5, size.height * 0.4),
      Offset(size.width * 0.6, size.height * 0.2),
      Offset(size.width * 0.7, size.height * 0.1),
      Offset(size.width * 0.8, size.height * 0.15),
      Offset(size.width * 0.9, size.height * 0.05),
      Offset(size.width, size.height * 0.2),
    ];

    // Draw line
    path.moveTo(points[0].dx, points[0].dy);
    for (int i = 1; i < points.length; i++) {
      path.lineTo(points[i].dx, points[i].dy);
    }
    canvas.drawPath(path, paint);

    // Draw gradient fill
    fillPath.moveTo(points[0].dx, points[0].dy);
    for (int i = 1; i < points.length; i++) {
      fillPath.lineTo(points[i].dx, points[i].dy);
    }
    fillPath.lineTo(size.width, size.height);
    fillPath.lineTo(0, size.height);
    fillPath.close();

    final gradient = LinearGradient(
      colors: [
        Color(0xFF00C087).withOpacity(0.3),
        Color(0xFF00C087).withOpacity(0.1),
        Color(0xFF00C087).withOpacity(0.0),
      ],
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    );

    final fillPaint = Paint()
      ..shader = gradient.createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    canvas.drawPath(fillPath, fillPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}