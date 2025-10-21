import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:roqqu/core/resources/app_colors.dart';
import 'package:roqqu/core/resources/assets/icons.dart';
import 'package:roqqu/core/utils/gap.dart';
import 'package:roqqu/core/utils/screen_utils.dart';
import 'package:roqqu/core/widgets/custom_btn.dart';
import 'package:roqqu/core/widgets/text_view.dart';

class TradingDetailsPage extends StatefulWidget {
  const TradingDetailsPage({super.key});

  @override
  State<TradingDetailsPage> createState() => _TradingDetailsPageState();
}

class _TradingDetailsPageState extends State<TradingDetailsPage> {
  int currentIndex =0;
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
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
          text: 'Trading details',
          fontSize: 16,
          fontWeight: FontWeight.w400,
        ),
      ),
      body: SizedBox(height: fullHeight(context),
        width: fullWidth(context),
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  children: [
                    Gap(20),
        
                    Row(
                      children: [
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              height: 50,
                              width: 50,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: AppColors.greenColor.withValues(alpha: .2),
                                shape: BoxShape.circle,
                                border: Border.all(color: AppColors.greenColor),
                              ),
                              child: TextView(text: 'JI', fontSize: 14,fontWeight: FontWeight.w700,color: AppColors.whiteColor,),
                            ),
                            Positioned(
                                right: 5,
                                bottom: -5,
                                child: SvgPicture.asset(AppIcons.badgeSvg))
                          ],
                        ),
                        Gap(10),
                        Column(
                          children: [
                            TextView(text: '500 Copiers'),
                            Row(
                              children: [
                                SvgPicture.asset(AppIcons.userSvg),
                                Gap(3),
                                TextView(text: 'Jay isisou', fontSize:  12, fontWeight: FontWeight.w400,),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                    Gap(20),
        
                    Row(
                      children: [
                        detailsPill('43 trading days'),
                        detailsPill('15% profit-share'),
                        detailsPill('56 total orders'),
                      ],
                    ),
                    Gap(25),
                    Stack(
                      children: [
                        Container(
                          width: fullWidth(context),
                          height: 84.h,
                          padding: EdgeInsets.symmetric(horizontal: 16,vertical: 10),
                          decoration: BoxDecoration(
                              color: AppColors.blackContColor,
                              border: Border.all(color: AppColors.blackContBorderColor),
                              borderRadius: BorderRadius.only(topRight: Radius.circular(20),topLeft: Radius.circular(20))
                          ),
                          child:Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextView(text: 'Certified PROtrader', fontSize: 14,fontWeight: FontWeight.w700,),
                              Gap(10),
                              Row(
                                children: [
                                  certifiedWidget(AppColors.greenColor,AppIcons.chartSvg,'High win rate'),
                                  Gap(10),
                                  certifiedWidget(AppColors.orangeColor,AppIcons.analysisSvg,'Great risk control'),
                                ],
                              )
                            ],
                          ),
                        ),
                        Positioned(
                            right: 10,
                            top: 10,
                            child: Row(children: [
                              SvgPicture.asset(AppIcons.globeSvg),
                              Gap(10),
                              SvgPicture.asset(AppIcons.verifiedSvg),
                            ],))
        
                      ],
                    ),
                    Gap(3),
                    Container(
                      height: 400.h,
                      width: fullWidth(context),
                      decoration: BoxDecoration(
                          color: AppColors.blackContColor,
                          border: Border.all(color: AppColors.blackContBorderColor)
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Container(
                            height: 50.h,
                            width: fullWidth(context),
                            padding: EdgeInsets.symmetric(horizontal: 16,),
                            color: AppColors.blackColor,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                chartTabs(text: 'Chart', index: 0),
                                chartTabs(text: 'Stats', index: 1),
                                chartTabs(text: 'All Trades', index: 2),
                                chartTabs(text: 'Copiers', index: 3),
                              ],
                            ),
                          ),
                          ROIHeader(),
        
                          Expanded(
                            child: ROILineChart(),
                          ),
                        ],
                      ),
                    ),
                    Gap(3),
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.blackColor,
                        border: Border.all(color: AppColors.blackContBorderColor)
                      ),
                      child:Column(
                        children: [

                        ],
                      ),
                    ),
                    Gap(100),
                  ],
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              child: Container(
                height: 150,
                width: fullWidth(context),
                color: AppColors.bgColor,
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                alignment: Alignment.center,
                child: CustomBtn(onTap: (){}, text: 'Copy trade',),
              ),
            )
          ],
        ),
      ),
    );
  }



  Widget chartTabs({int index = 0 , String? text}){
    return GestureDetector(
      onTap: (){
        setState(() {
          currentIndex = index ;
        });
      },
      child: Column(
        children: [
          TextView(text: text!, fontSize: 14,fontWeight: FontWeight.w500,height: 3, color: currentIndex == index ?AppColors.whiteColor:AppColors.greyColor,),
         Container(height: 2,
            width: 60.w,color: currentIndex == index ?  AppColors.blueColor : AppColors.transparent,)
        ],
      ),
    );
  }
  Widget detailsPill(String? text){
    return Container(
      width: 110.w,
      height: 32.h,
      alignment: Alignment.center,
      margin: EdgeInsets.only(right: 3),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          color: AppColors.blackContBorderColor
      ),
      child: TextView(text: text!, fontSize: 12,fontWeight: FontWeight.w400,color: AppColors.greyColor),
    );
  }

  Widget certifiedWidget( Color color,String icon, text){
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15,vertical: 10),
      decoration: BoxDecoration(color: color.withValues(alpha: .1),borderRadius: BorderRadius.circular(10)),
      child: Row(
        children: [
          SvgPicture.asset(icon),
          Gap(10),
          TextView(text: text, color: color,fontSize: 12,)
        ],
      ),
    );
  }
}


class ROILineChart extends StatelessWidget {
  const ROILineChart({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16,vertical: 16),
      child: LineChart(
        LineChartData(
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: 1,
            getDrawingHorizontalLine: (value) {
              return FlLine(
                color: Color(0xFF2A2D35),
                strokeWidth: 1,
              );
            },
          ),
          titlesData: FlTitlesData(
            show: true,
            rightTitles: AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            topTitles: AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: 1,
                getTitlesWidget: (value, meta) {
                  return Text(
                    '123%',
                    style: TextStyle(
                      color: Color(0xFF6B7280),
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  );
                },
                reservedSize: 45,
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: 1,
                getTitlesWidget: (value, meta) {
                  const dates = [
                    '03-23',
                    '03-24',
                    '03-25',
                    '03-26',
                    '03-27',
                    '03-28',
                  ];
                  if (value.toInt() >= 0 && value.toInt() < dates.length) {
                    return Padding(
                      padding: EdgeInsets.only(top: 10.h,),
                      child: Text(
                        dates[value.toInt()],
                        style: TextStyle(
                          color: Color(0xFF6B7280),
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    );
                  }
                  return Text('');
                },
                reservedSize: 30,
              ),
            ),
          ),
          borderData: FlBorderData(show: false),
          minX: 0,
          maxX: 5,
          minY: 0,
          maxY: 5,
          lineBarsData: [
            LineChartBarData(
              spots: [
                FlSpot(0, 1),
                FlSpot(0.5, 1.2),
                FlSpot(1, 0.8),
                FlSpot(1.5, 1.0),
                FlSpot(2, 1.5),
                FlSpot(2.5, 2.2),
                FlSpot(3, 2.0),
                FlSpot(3.5, 2.5),
                FlSpot(4, 3.5),
                FlSpot(4.5, 4.0),
                FlSpot(5, 3.8),
              ],
              isCurved: true,
              color: Color(0xFF00C087),
              barWidth: 3,
              isStrokeCapRound: true,
              dotData: FlDotData(show: false),
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF00C087).withOpacity(0.4),
                    Color(0xFF00C087).withOpacity(0.3),
                    Color(0xFF00C087).withOpacity(0.2),
                    Color(0xFF00C087).withOpacity(0.1),
                    Color(0xFF00C087).withOpacity(0.0),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class ROIHeader extends StatefulWidget {
  final Function(String)? onPeriodChanged;

  const ROIHeader({
    Key? key,
    this.onPeriodChanged,
  }) : super(key: key);

  @override
  State<ROIHeader> createState() => _ROIHeaderState();
}

class _ROIHeaderState extends State<ROIHeader> {
  String selectedPeriod = '7 days';

  final List<TimePeriod> periods = [
    TimePeriod(label: '7 days', value: '7d'),
    TimePeriod(label: '2 weeks', value: '2w'),
    TimePeriod(label: '1 month', value: '1m'),
    TimePeriod(label: '3 months', value: '3m'),
    TimePeriod(label: '6 months', value: '6m'),
    TimePeriod(label: '1 year', value: '1y'),
    TimePeriod(label: 'All time', value: 'all'),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'ROI',
            style: TextStyle(
              color: Colors.white,
              fontSize: 14.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          PopupMenuButton<String>(
            initialValue: selectedPeriod,
            color: Color(0xFF2A2D35),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            offset: Offset(0, 50),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: Color(0xFF2A2D35),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    selectedPeriod,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Icon(
                    Icons.keyboard_arrow_down,
                    color: Colors.white,
                    size: 20.sp,
                  ),
                ],
              ),
            ),
            itemBuilder: (BuildContext context) {
              return periods.map((TimePeriod period) {
                return PopupMenuItem<String>(
                  value: period.label,
                  child: Text(
                    period.label,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              }).toList();
            },
            onSelected: (String value) {
              setState(() {
                selectedPeriod = value;
              });
              final period = periods.firstWhere((p) => p.label == value);
              widget.onPeriodChanged?.call(period.value);
            },
          ),
        ],
      ),
    );
  }
}

class TimePeriod {
  final String label;
  final String value;

  TimePeriod({required this.label, required this.value});
}