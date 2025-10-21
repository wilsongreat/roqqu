import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:roqqu/core/resources/app_colors.dart';
import 'package:roqqu/features/dashboard/data/models/dashboard_model.dart';
import 'package:roqqu/features/home/presentation/widgets/trade_bottom_sheet.dart';


class DashboardView extends StatefulWidget {
  const DashboardView({
    Key? key,
    this.selectedIndex = 0,
    required this.screens,
    required this.navigationBarItems,
  }) : super(key: key);

  final int selectedIndex;
  final List<Widget> screens;
  final List<DashboardModel> navigationBarItems;

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  late int _selectedIndex = widget.selectedIndex;
  late List<DashboardModel> navigationBarItems;
  late List<Widget> screens;
  bool _isRotated = false;

  @override
  void initState() {
    super.initState();
    navigationBarItems = widget.navigationBarItems;
    screens = widget.screens;
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens.elementAt(_selectedIndex),
      bottomNavigationBar: Stack(
        children: [
          BottomNavigationBar(
            currentIndex: _selectedIndex,
            onTap: _onItemTapped,
            type: BottomNavigationBarType.fixed,
            backgroundColor: Color(0XFF262932),
            selectedFontSize: 10.sp,
            unselectedFontSize: 10.sp,
            selectedItemColor: AppColors.whiteColor,
            unselectedItemColor: AppColors.greyColor,
            items: List.generate(
              navigationBarItems.length,
                  (index) {
                final item = navigationBarItems[index];
                return _navigationBarItem(
                  icon: item.icon,
                  child: item.child,
                  label: item.label?? '',
                );
              },
            ),
          ),
          Positioned(
            bottom: 49,
            left: 178,
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _isRotated = !_isRotated;
                  TradeOverlay.show(context);
                });
              },
              child: Container(
                height: 60,
                width: 60,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0XFF1D3573),
                      Color(0XFF2764FF),
                    ],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                  shape: BoxShape.circle,
                ),
                child: AnimatedRotation(
                  turns: _isRotated ? 0.125 : 0,
                  duration: Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  child: Icon(
                    Icons.close,
                    color: Colors.white,
                    size: 25,
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  BottomNavigationBarItem _navigationBarItem({
    required String icon,
    required String label,
    Widget? child ,
  }) {
    return BottomNavigationBarItem(
      icon: Padding(
        padding: EdgeInsets.symmetric(vertical: 10.h * 0.5),
        child: child ?? SvgPicture.asset(
          icon,
          colorFilter: const ColorFilter.mode(
            AppColors.greyColor,
            BlendMode.srcIn,
          ),
        ),
      ),
      activeIcon:  child ?? Padding(
        padding: EdgeInsets.symmetric(vertical: 10.h * 0.5),
        child: Badge(
          backgroundColor: AppColors.orangeColor,
          smallSize: 10,
          child: SvgPicture.asset(
            icon,
            colorFilter: const ColorFilter.mode(
              AppColors.whiteColor,
              BlendMode.srcIn,
            ),
          ),
        ),
      ) ,
      label: label,
    );
  }
}
