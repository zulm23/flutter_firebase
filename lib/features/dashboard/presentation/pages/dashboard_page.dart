import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/dashboard_index_provider.dart';
import '../widgets/dashboard_bottom_nav.dart';
import 'calendar_page.dart';
import 'home_page.dart';
import 'news_page.dart';
import 'profile_page.dart';

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(dashboardIndexProvider);

    final pages = [
      const HomePage(),
      const NewsPage(),
      const CalendarPage(),
      const ProfilePage(),
    ];

    return Scaffold(
      body: IndexedStack(index: currentIndex, children: pages),
      bottomNavigationBar: DashboardBottomNav(
        currentIndex: currentIndex,
        onTap: (index) {
          ref.read(dashboardIndexProvider.notifier).changeIndex(index);
        },
      ),
    );
  }
}
