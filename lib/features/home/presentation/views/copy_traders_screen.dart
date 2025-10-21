import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:roqqu/core/resources/app_colors.dart';
import 'package:roqqu/core/resources/assets/images.dart';
import 'package:roqqu/core/utils/gap.dart';
import 'package:roqqu/core/utils/screen_utils.dart';
import 'package:roqqu/core/widgets/custom_btn.dart';
import 'package:roqqu/core/widgets/text_view.dart';
import 'package:roqqu/features/home/presentation/views/copy_trader_home_page.dart';
import 'package:roqqu/features/home/presentation/views/risk_level_page.dart';

class CopyTradersScreen extends StatefulWidget {
  const CopyTradersScreen({super.key});

  @override
  State<CopyTradersScreen> createState() => _CopyTradersScreenState();
}

class _CopyTradersScreenState extends State<CopyTradersScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  final List<OnboardingData> pages = [
    OnboardingData(
      title: 'Copy PRO traders',
      description:
      'Leverage expert strategies from professional traders to boost your trading results.',
      image: AppImages.copyTradeImg,
    ),
    OnboardingData(
      title: 'Do less, Win more',
      description:
      'Streamline your approach to trading and increase your winning potential effortlessly.',
      image: AppImages.copyTradeImg,
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1A1D28),
      appBar: AppBar(
        backgroundColor: Color(0xFF1A1D28),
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
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
            child: Row(
              children: List.generate(
                pages.length,
                    (index) => Expanded(
                  child: Container(
                    height: 3.h,
                    margin: EdgeInsets.symmetric(horizontal: 4.w),
                    decoration: BoxDecoration(
                      color: _currentPage == index
                          ? AppColors.blueColor
                          : AppColors.greyColor.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              ),
            ),
          ),

          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: pages.length,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemBuilder: (context, index) {
                return OnboardingPage(data: pages[index]);
              },
            ),
          ),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              children: [
                GestureDetector(
                  onTap: () {},
                  child: TextView(
                    text: 'Watch a how to video',
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: AppColors.blueColor,
                  ),
                ),
                Gap(30),
                CustomBtn(
                  text: 'Get Started',
                    onTap:  () {
                  if (_currentPage < pages.length - 1) {
                    _pageController.nextPage(
                      duration: Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  } else {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => RiskLevelPage()));
                  }
                }),
                Gap(50),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class OnboardingData {
  final String title;
  final String description;
  final String image;

  OnboardingData({
    required this.title,
    required this.description,
    required this.image,
  });
}

class OnboardingPage extends StatelessWidget {
  final OnboardingData data;

  const OnboardingPage({
    Key? key,
    required this.data,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Gap(20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextView(
                text: data.title,
                fontSize: 28,
                fontWeight: FontWeight.w800,
              ),
              Gap(12),
              TextView(
                text: data.description,
                color: AppColors.greyColor,
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
            ],
          ),

          Expanded(
            child: Center(
              child: Image.asset(
                data.image,
                height: fullHeight(context) * 0.5,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ],
      ),
    );
  }
}