import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'dart:ui';

import 'package:roqqu/core/resources/app_colors.dart';
import 'package:roqqu/core/resources/assets/icons.dart';
import 'package:roqqu/core/utils/gap.dart';
import 'package:roqqu/core/utils/screen_utils.dart';
import 'package:roqqu/core/widgets/text_view.dart';

class TradeOverlay {
  static OverlayEntry? _overlayEntry;

  static void show(BuildContext context) {
    if (_overlayEntry != null) return;

    _overlayEntry = OverlayEntry(
      builder: (context) => TradeOverlayWidget(
        onDismiss: () => hide(),
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);
  }

  static void hide() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }
}

class TradeOverlayWidget extends StatefulWidget {
  final VoidCallback onDismiss;

  const TradeOverlayWidget({
    Key? key,
    required this.onDismiss,
  }) : super(key: key);

  @override
  State<TradeOverlayWidget> createState() => _TradeOverlayWidgetState();
}

class _TradeOverlayWidgetState extends State<TradeOverlayWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _dismiss() async {
    await _controller.reverse();
    widget.onDismiss();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Stack(
        children: [
          GestureDetector(
            onTap: _dismiss,
            child: AnimatedBuilder(
              animation: _animation,
              builder: (context, child) {
                return BackdropFilter(
                  filter: ImageFilter.blur(
                    sigmaX: _animation.value * 5,
                    sigmaY: _animation.value * 5,
                  ),
                  child: Container(
                    color: Colors.black.withOpacity(_animation.value * 0.5),
                  ),
                );
              },
            ),
          ),
          Positioned(
            left: 20.w,
            right: 20.w,
            top: 80,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 1),
                end: Offset.zero,
              ).animate(_animation),
              child: Container(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * 0.79,
                ),
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.blackColor,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    // mainAxisSize: MainAxisSize.min,
                    children: [
                      TextView(text: 'Trade', fontSize: 14,fontWeight: FontWeight.w700,color: AppColors.greyColor,),
                      Gap(15),
                      Container(
                        width: fullWidth(context),
                        decoration: BoxDecoration(
                          color: AppColors.blackContColor,
                          border: Border.all(color: AppColors.blackContBorderColor),
                          borderRadius: BorderRadius.circular(20)
                        ),
                        child: Column(
                          children: [
                            TradeMenuItem( title: 'Buy', onTap: (){}),
                            TradeMenuItem( title: 'Sell', onTap: (){}),
                            TradeMenuItem( title: 'Swap', onTap: (){}),
                            TradeMenuItem( title: 'Send', onTap: (){}),
                            TradeMenuItem( title: 'Receive',hasNewBadge: true, onTap: (){}),
                          ],
                        ),
                      ),
                      Gap(20),
                      TextView(text: 'Earn', fontSize: 14,fontWeight: FontWeight.w700,color: AppColors.greyColor,),
                      Gap(15),
                      Container(
                        width: fullWidth(context),
                        decoration: BoxDecoration(
                            color: AppColors.blackContColor,
                            border: Border.all(color: AppColors.blackContBorderColor),
                            borderRadius: BorderRadius.circular(20)
                        ),
                        child: Column(
                          children: [
                            TradeMenuItem( title: 'Roqq’n’roll', onTap: (){},hasNewBadge: true,),
                            TradeMenuItem( title: 'Savings', onTap: (){}),
                            TradeMenuItem( title: 'Swap', onTap: (){}),
                            TradeMenuItem( title: 'Missions', onTap: (){},hasNewBadge: true,),
                            TradeMenuItem( title: 'Copy trading', onTap: (){},hasNewBadge: true,),
                          ],
                        ),
                      ),

                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TradeMenuItem extends StatelessWidget {
  final String title;
  final bool hasNewBadge;
  final VoidCallback onTap;

  const TradeMenuItem({
    Key? key,
    required this.title,
    this.hasNewBadge = false,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10,vertical: 7),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(15.sp),
                  decoration: BoxDecoration(
                    color: Color(0XFF2A2F36),
                    shape: BoxShape.circle
                  ),
                  child: SvgPicture.asset(AppIcons.coins)
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                if (hasNewBadge)
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                    decoration: BoxDecoration(
                      color: Color(0xFFFF9500).withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Text(
                      'New',
                      style: TextStyle(
                        color: Color(0xFFFF9500),
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                SizedBox(width: 8.w),
                Icon(
                  Icons.chevron_right,
                  color: Colors.white.withOpacity(0.5),
                  size: 24.sp,
                ),
              ],
            ),
          ),
          Divider(color: AppColors.blackContBorderColor,)
        ],
      ),
    );
  }
}