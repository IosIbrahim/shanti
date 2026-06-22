import 'package:dr_baksh_dashboard/feature/home/presentation/widgets/user_data.dart';
import 'package:flutter/material.dart';

import '../../../../../core/core.dart';
import '../../../../../core/routes/dashboard_feature.dart';
import '../../models/home_card_item_model.dart';
import '../../widgets/home_app_bar.dart';
import '../../widgets/home_card_item.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool isDarkMode = false;

  final List<HomeCardItemModel> _cardItems = const [
    HomeCardItemModel(
      title: 'Inpatient',
      subtitle: 'Wards & Beds',
      count: '200',
      countLabel: 'Patients',
      iconColor: Color(0xFF3DDC84),
      iconColorEnd: Color(0xFF2BBF72),
      feature: DashboardFeature.inpatient,
    ),
    HomeCardItemModel(
      title: 'Outpatient',
      subtitle: 'Clinics & Visits',
      count: '342',
      countLabel: 'Visits',
      iconColor: Color(0xFF4BCDDD),
      iconColorEnd: Color(0xFF1B5EF7),
      feature: DashboardFeature.outpatient,
    ),
    HomeCardItemModel(
      title: 'Emergency',
      subtitle: 'ER & Triage',
      count: '58',
      countLabel: 'Active',
      iconColor: Color(0xFFFF6B81),
      iconColorEnd: Color(0xFFFF4D4D),
      feature: DashboardFeature.emergency,
    ),
    HomeCardItemModel(
      title: 'HR',
      subtitle: 'Staff Management',
      count: '412',
      countLabel: 'Staff',
      iconColor: Color(0xFF8B5CF6),
      iconColorEnd: Color(0xFF6D40C6),
      feature: DashboardFeature.hr,
    ),
    HomeCardItemModel(
      title: 'Revenue',
      subtitle: 'Financial Overview',
      count: '94K',
      countLabel: 'Today',
      iconColor: Color(0xFFF0A500),
      iconColorEnd: Color(0xFFD97706),
      feature: DashboardFeature.revenue,
    ),
    HomeCardItemModel(
      title: 'Operating',
      subtitle: 'Surgery & Procedures',
      count: '12',
      countLabel: 'Scheduled',
      iconColor: Color(0xFF0076A8),
      iconColorEnd: Color(0xFF005C87),
      feature: DashboardFeature.operating,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorDarkOrLightMode(
        isDarkMode,
        AppColors.darkMode,
        AppColors.grayBg,
      ),
      appBar: AppBar(
        backgroundColor: AppColors.primaryBlue,
        toolbarHeight: AppDimension.d1_5,
        elevation: 0,
      ),
      body: _getHomScreenContent(),
    );
  }

  Widget _getHomScreenContent() {
    return Stack(
      children: [
        Container(
          height: AppDimension.d280,
          decoration: BoxDecoration(
            color: AppColors.primaryBlue,
            image: const DecorationImage(
              image: AssetImage(ImageAssets.homeBackgroundIcon),
              fit: BoxFit.cover,
              opacity: 0.2,
            ),
          ),
        ),
        Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            HomeAppBar(
              isDarkMode: isDarkMode,
              showFilterButton: true,
              showBackButton: false,
            ),
            const SizedBox(height: AppGap.g40),
            const Padding(
              padding: EdgeInsets.only(left: AppPadding.p18),
              child: UserData(),
            ),
            const SizedBox(height: AppGap.g16),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppPadding.p16,
                  vertical: AppPadding.p10,
                ),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: AppGap.g12,
                    mainAxisSpacing: AppGap.g12,
                    childAspectRatio: 0.78,
                  ),
                  itemCount: _cardItems.length,
                  itemBuilder: (context, index) {
                    final item = _cardItems[index];
                    return HomeCardItem(
                      isDarkMode: isDarkMode,
                      item: item,
                      onTap: () => _onCardTap(item),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  void _onCardTap(HomeCardItemModel item) {
    final route = item.feature?.route;
    if (route != null) Navigator.of(context).pushNamed(route);
  }
}
