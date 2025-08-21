import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/app_state.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/sidebar.dart';
import '../widgets/dashboard_content.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(
      builder: (context, appState, _) {
        return ResponsiveLayout(
          mobile: _MobileLayout(),
          tablet: _TabletLayout(),
          desktop: _DesktopLayout(),
        );
      },
    );
  }
}

class _MobileLayout extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(
      builder: (context, appState, _) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Dashboard'),
            actions: [
              IconButton(
                icon: Icon(appState.isDarkMode ? Icons.light_mode : Icons.dark_mode),
                onPressed: () => appState.toggleTheme(),
              ),
            ],
          ),
          drawer: const Sidebar(),
          body: const DashboardContent(),
        );
      },
    );
  }
}

class _TabletLayout extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(
      builder: (context, appState, _) {
        return Scaffold(
          body: Row(
            children: [
              const SizedBox(width: 250, child: Sidebar()),
              Expanded(
                child: Column(
                  children: [
                    Container(
                      height: 60,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surface,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Dashboard',
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          IconButton(
                            icon: Icon(appState.isDarkMode ? Icons.light_mode : Icons.dark_mode),
                            onPressed: () => appState.toggleTheme(),
                          ),
                        ],
                      ),
                    ),
                    const Expanded(child: DashboardContent()),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _DesktopLayout extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(
      builder: (context, appState, _) {
        return Scaffold(
          body: Row(
            children: [
              const SizedBox(width: 280, child: Sidebar()),
              Expanded(
                child: Column(
                  children: [
                    Container(
                      height: 70,
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surface,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Advanced Dashboard',
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Row(
                            children: [
                              Container(
                                width: 300,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: Theme.of(context).colorScheme.surface,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: Theme.of(context).colorScheme.outline.withOpacity(0.3),
                                  ),
                                ),
                                child: TextField(
                                  decoration: const InputDecoration(
                                    hintText: 'Search...',
                                    prefixIcon: Icon(Icons.search, size: 20),
                                    border: InputBorder.none,
                                    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                  ),
                                  onChanged: (value) => appState.setSearchQuery(value),
                                ),
                              ),
                              const SizedBox(width: 16),
                              IconButton(
                                icon: Icon(appState.isDarkMode ? Icons.light_mode : Icons.dark_mode),
                                onPressed: () => appState.toggleTheme(),
                              ),
                              const SizedBox(width: 8),
                              const CircleAvatar(
                                radius: 18,
                                backgroundImage: NetworkImage('https://picsum.photos/100/100?random=1'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Expanded(child: DashboardContent()),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}