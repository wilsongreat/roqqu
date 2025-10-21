import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:roqqu/core/resources/app_colors.dart';
import 'package:roqqu/core/resources/assets/icons.dart';
import 'package:roqqu/core/utils/gap.dart';
import 'package:roqqu/core/utils/screen_utils.dart';
import 'package:roqqu/core/widgets/text_view.dart';

class DelistingCoinsCarousel extends StatefulWidget {
  const DelistingCoinsCarousel({Key? key}) : super(key: key);

  @override
  State<DelistingCoinsCarousel> createState() => _DelistingCoinsCarouselState();
}

class _DelistingCoinsCarouselState extends State<DelistingCoinsCarousel> {
  final PageController _pageController = PageController(
    viewportFraction: 0.95,
  );
  int _currentPage = 0;

  final List<NoticeCardData> notices = [
    NoticeCardData(
      title: 'Delisting coins',
      description: 'View the list of coins we are delisting',
      badge: 'Urgent Notice',
      badgeColor: AppColors.redColor,
    ),
    NoticeCardData(
      title: 'New Trading Pairs',
      description: 'Check out our newly added trading pairs',
      badge: 'New',
      badgeColor: AppColors.primaryColor,
    ),
    NoticeCardData(
      title: 'System Maintenance',
      description: 'Scheduled maintenance on Sunday 2AM',
      badge: 'Important',
      badgeColor: Colors.orange,
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 74.h,
          child: PageView.builder(
            controller: _pageController,
            itemCount: notices.length,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            itemBuilder: (context, index) {
              return AnimatedBuilder(
                animation: _pageController,
                builder: (context, child) {
                  double value = 1.0;
                  if (_pageController.position.haveDimensions) {
                    value = _pageController.page! - index;
                    value = (1 - (value.abs() * 0.1)).clamp(0.9, 1.0);
                  }
                  return Center(
                    child: SizedBox(
                      height: Curves.easeOut.transform(value) * 74.h,
                      child: child,
                    ),
                  );
                },
                child: NoticeCard(data: notices[index]),
              );
            },
          ),
        ),
        const Gap(15),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            notices.length,
                (index) => AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              height: 8,
              width: _currentPage == index ? 24 : 8,
              margin: EdgeInsets.only(right: 4),
              decoration: BoxDecoration(
                color: _currentPage == index
                    ? AppColors.whiteColor
                    : AppColors.greyColor.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class NoticeCardData {
  final String title;
  final String description;
  final String badge;
  final Color badgeColor;

  NoticeCardData({
    required this.title,
    required this.description,
    required this.badge,
    required this.badgeColor,
  });
}

class NoticeCard extends StatelessWidget {
  final NoticeCardData data;

  const NoticeCard({
    Key? key,
    required this.data,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 74.h,
      width: fullWidth(context),
      margin: EdgeInsets.only(right: 8),
      padding: EdgeInsets.only(left: 10),
      decoration: BoxDecoration(
        color: AppColors.blackContColor,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.blackContBorderColor),
      ),
      child: Stack(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: AppColors.blackColor,
                child: Badge(
                  backgroundColor: data.badgeColor,
                  smallSize: 7,
                  child: SvgPicture.asset(AppIcons.notifSvg),
                ),
              ),
              Gap(10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextView(
                      text: data.title,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                    TextView(
                      text: data.description,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: AppColors.greyColor,
                    ),
                  ],
                ),
              ),
            ],
          ),
          Positioned(
            right: 0,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              decoration: BoxDecoration(
                color: data.badgeColor.withOpacity(0.1),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(10),
                  topRight: Radius.circular(10),
                ),
              ),
              child: TextView(
                text: data.badge,
                fontSize: 12,
                color: data.badgeColor,
              ),
            ),
          )
        ],
      ),
    );
  }
}