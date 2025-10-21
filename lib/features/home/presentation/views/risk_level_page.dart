import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:roqqu/core/resources/app_colors.dart';
import 'package:roqqu/core/utils/gap.dart';
import 'package:roqqu/core/utils/screen_utils.dart';
import 'package:roqqu/core/widgets/custom_btn.dart';
import 'package:roqqu/core/widgets/text_view.dart';
import 'package:roqqu/features/home/presentation/views/copy_trader_home_page.dart';

class RiskLevelPage extends StatefulWidget {
  const RiskLevelPage({super.key});

  @override
  State<RiskLevelPage> createState() => _RiskLevelPageState();
}

class _RiskLevelPageState extends State<RiskLevelPage> {
  int? selectedIndex;

  final List<RiskLevelData> riskLevels = [
    RiskLevelData(
      title: 'Conservative profile',
      description:
      'Conservative profile involves stable returns from proven strategies with minimal volatility.',
    ),
    RiskLevelData(
      title: 'Steady growth profile',
      description:
      'Steady growth involves balanced gains with moderate fluctuations in strategy performance.',
    ),
    RiskLevelData(
      title: 'Exponential growth profile',
      description:
      'It has potentials for significant gains or losses due to aggressive trading and market exposure.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1A1D28),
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
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Gap(20),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextView(
                          text: 'What risk level are you comfortable exploring?',
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                        ),
                        Gap(12),
                        TextView(
                          text: 'Choose a level',
                          color: AppColors.greyColor,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                      ],
                    ),
                    Gap(30),
                    ...List.generate(
                      riskLevels.length,
                          (index) => Padding(
                        padding: EdgeInsets.only(bottom: 16.h),
                        child: RiskLevelCard(
                          data: riskLevels[index],
                          isSelected: selectedIndex == index,
                          onTap: () {
                            setState(() {
                              selectedIndex = index;
                            });
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            CustomBtn(text: 'Proceed',onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (_) => CopyTraderHomePage()));
            }),
            Gap(70)
          ],
        ),
      ),
    );
  }
}


class RiskLevelData {
  final String title;
  final String description;

  RiskLevelData({
    required this.title,
    required this.description,
  });
}

class RiskLevelCard extends StatelessWidget {
  final RiskLevelData data;
  final bool isSelected;
  final VoidCallback onTap;

  const RiskLevelCard({
    Key? key,
    required this.data,
    required this.isSelected,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: fullWidth(context),
        clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(
          color: AppColors.blackContColor,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: isSelected
                ? AppColors.blueColor
                : AppColors.blackContBorderColor,
            width: isSelected ? 2 : 1,
          ),
        ),

        child: Stack(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextView(
                    text: data.title,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.whiteColor,
                  ),
                  Gap(8),
                  TextView(
                    text: data.description,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: AppColors.greyColor,
                  ),
                ],
              ),
            ),
            if (isSelected)
              Positioned(
                top: 0,
                right: 0,
                child: Container(
                  width: 24.w,
                  height:20.h,
                  decoration: BoxDecoration(
                    color: AppColors.blueColor,
                    borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20))

                  ),
                  child: Icon(
                    Icons.check,
                    color: Colors.white,
                    size: 12.sp,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}