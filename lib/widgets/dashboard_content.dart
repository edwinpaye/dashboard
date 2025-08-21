import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/app_state.dart';
import '../widgets/overview_page.dart';
import '../widgets/analytics_page.dart';
import '../widgets/data_table_page.dart';
import '../widgets/gallery_page.dart';
import '../widgets/forms_page.dart';
import '../widgets/charts_page.dart';

class DashboardContent extends StatelessWidget {
  const DashboardContent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(
      builder: (context, appState, _) {
        switch (appState.selectedIndex) {
          case 0:
            return const OverviewPage();
          case 1:
            return const AnalyticsPage();
          case 2:
            return const DataTablePage();
          case 3:
            return const GalleryPage();
          case 4:
            return const FormsPage();
          case 5:
            return const ChartsPage();
          default:
            return const OverviewPage();
        }
      },
    );
  }
}