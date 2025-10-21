import 'package:flutter/material.dart';
import 'package:roqqu/core/resources/app_colors.dart';
import 'package:roqqu/core/resources/assets/icons.dart';
import 'package:roqqu/features/dashboard/data/models/dashboard_model.dart';
import 'package:roqqu/features/dashboard/presentation/widgets/dashboard_view.dart';
import 'package:roqqu/features/home/presentation/views/home_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key, this.selectedIndex = 0}) : super(key: key);

  final int selectedIndex;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {

  @override
  void initState() {
    super.initState();
  }


  late final int _selectedIndex = widget.selectedIndex;
  List<DashboardModel> navigationBarItems = [
      DashboardModel(label: 'Home', icon: AppIcons.homeSvg),
      DashboardModel(label: 'Wallet', icon: AppIcons.walletSvg),
      DashboardModel(label: '', icon: AppIcons.trxSvg,child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.blueColor,
          shape: BoxShape.circle
        ),
        child:  Icon(
          Icons.close,
          color: Colors.white,
          size: 15,
        ),
      )),
      DashboardModel(label: 'History', icon: AppIcons.trxSvg),
      DashboardModel(label: 'Profile', icon: AppIcons.profileSvg),
      // DashboardModel(label: 'Inventory', icon: AppIcons.cylinder),
  ];


  final List<Widget> screens = <Widget>[
    HomeScreen(),
     Container(),
     Container(),
     Container(),
     Container(),
  ];

  @override
  Widget build(BuildContext context) {
    return DashboardView(
      selectedIndex: _selectedIndex,
      screens: screens,
      navigationBarItems: navigationBarItems,
    );
  }
}
