import 'package:adstack_dash/chart_tile.dart';
import 'package:adstack_dash/grad_tile.dart';
import 'package:adstack_dash/left_sidebar.dart';
import 'package:adstack_dash/project_dashboard_row.dart';
import 'package:adstack_dash/right_sidebar.dart';
import 'package:adstack_dash/secondary_tile.dart';
import 'package:adstack_dash/top_table.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class Creator {
  final String name;
  final int artworks;
  final double ratings;

  Creator({required this.name, required this.artworks, required this.ratings});
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  final LineChartData lineChartData = LineChartData(
    gridData: const FlGridData(show: false),
    titlesData: FlTitlesData(
      leftTitles: AxisTitles(
        sideTitles: SideTitles(
          showTitles: true,
          reservedSize: 40,
          interval: 10,
          getTitlesWidget: (value, meta) {
            return SideTitleWidget(
              meta: meta,
              space: 8,
              child: Text(
                value.toInt().toString(),
                style: TextStyle(
                  color: Colors.black.withValues(alpha: 0.8),
                  fontWeight: FontWeight.w500,
                  fontSize: 12,
                ),
              ),
            );
          },
        ),
      ),
      bottomTitles: AxisTitles(
        sideTitles: SideTitles(
          showTitles: true,
          reservedSize: 32,
          interval: 1,
          getTitlesWidget: (value, meta) {
            return SideTitleWidget(
              meta: meta,
              space: 8,
              child: Text(
                value.toInt().toString(),
                style: TextStyle(
                  color: Colors.black.withValues(alpha: 0.8),
                  fontWeight: FontWeight.w500,
                  fontSize: 12,
                ),
              ),
            );
          },
        ),
      ),
      rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
    ),
    borderData: FlBorderData(
      show: true,
      border: Border(
        left: BorderSide(color: Colors.black.withValues(alpha: 0.15), width: 1),
        bottom: BorderSide(
          color: Colors.black.withValues(alpha: 0.15),
          width: 1,
        ),
      ),
    ),
    lineBarsData: [
      LineChartBarData(
        spots: const [
          FlSpot(2020, 10),
          FlSpot(2021, 40),
          FlSpot(2022, 10),
          FlSpot(2023, 30),
          FlSpot(2024, 20),
          FlSpot(2025, 20),
        ],
        isCurved: true,
        curveSmoothness: 0.35,
        gradient: const LinearGradient(
          colors: [Color(0xFF2196F3), Color(0xFF9C27B0)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        barWidth: 3.5,
        isStrokeCapRound: true,
        dotData: FlDotData(
          show: true,
          getDotPainter: (spot, percent, barData, index) => FlDotCirclePainter(
            radius: 3.5,
            color: const Color(0xFF2196F3),
            strokeWidth: 2,
            strokeColor: const Color(0xFF0E0653),
          ),
        ),
        belowBarData: BarAreaData(
          show: true,
          gradient: LinearGradient(
            colors: [
              const Color(0xFF2196F3).withOpacity(0.2),
              const Color(0xFF9C27B0).withOpacity(0.02),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
      ),
      LineChartBarData(
        spots: const [
          FlSpot(2020, 50),
          FlSpot(2021, 30),
          FlSpot(2022, 40),
          FlSpot(2023, 20),
          FlSpot(2024, 30),
          FlSpot(2025, 10),
        ],
        isCurved: true,
        curveSmoothness: 0.35,
        gradient: const LinearGradient(
          colors: [Color(0xFFFF9800), Color(0xFFE91E63)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        barWidth: 3.5,
        isStrokeCapRound: true,
        dotData: FlDotData(
          show: true,
          getDotPainter: (spot, percent, barData, index) => FlDotCirclePainter(
            radius: 3.5,
            color: const Color(0xFFFF9800),
            strokeWidth: 2,
            strokeColor: const Color(0xFF0E0653),
          ),
        ),
        belowBarData: BarAreaData(
          show: true,
          gradient: LinearGradient(
            colors: [
              const Color(0xFFFF9800).withValues(alpha: 0.15),
              const Color(0xFFE91E63).withValues(alpha: 0.01),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
      ),
    ],
  );

  final List<Creator> topCreators = [
    Creator(name: 'Creator 1', artworks: 9877, ratings: 4.8),
    Creator(name: 'Creator 2', artworks: 8254, ratings: 4.0),
    Creator(name: 'Creator 3', artworks: 8011, ratings: 4.5),
    Creator(name: 'Creator 4', artworks: 7992, ratings: 3.9),
    Creator(name: 'Creator 5', artworks: 7753, ratings: 3.8),
    Creator(name: 'Creator 6', artworks: 7212, ratings: 3.2),
    Creator(name: 'Creator 7', artworks: 6986, ratings: 3.0),
    Creator(name: 'Creator 8', artworks: 6657, ratings: 3.0),
    Creator(name: 'Creator 9', artworks: 5123, ratings: 2.6),
    Creator(name: 'Creator 10', artworks: 4035, ratings: 2.3),
  ];

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;
    final double appBarHeight = AppBar().preferredSize.height;
    final double statusBarHeight = MediaQuery.of(context).padding.top;
    final double availableHeight =
        screenHeight - appBarHeight - statusBarHeight - 32.0;

    final bool isDesktop = screenWidth >= 850;

    return Scaffold(
      drawer: !isDesktop
          ? Drawer(
              child: LeftSidebar(
                selectedIndex: selectedIndex,
                isMobile: true,
                onNavIndexChanged: (index) {
                  setState(() {
                    selectedIndex = index;
                  });
                  Navigator.pop(context);
                },
              ),
            )
          : null,

      endDrawer: !isDesktop ? const Drawer(child: RightSidebar()) : null,

      bottomNavigationBar: !isDesktop
          ? BottomNavigationBar(
              currentIndex: selectedIndex > 4 ? 0 : selectedIndex,
              onTap: (index) {
                setState(() {
                  selectedIndex = index;
                });
              },
              type: BottomNavigationBarType.fixed,
              backgroundColor: Colors.white,
              selectedItemColor: const Color.fromARGB(255, 24, 0, 82),
              unselectedItemColor: Colors.grey,
              selectedFontSize: 10,
              unselectedFontSize: 10,
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
                BottomNavigationBarItem(
                  icon: Icon(Icons.people),
                  label: 'Employees',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.assignment_turned_in_sharp),
                  label: 'Attendance',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.summarize),
                  label: 'Summary',
                ),
                BottomNavigationBarItem(icon: Icon(Icons.info), label: 'Info'),
              ],
            )
          : null,

      appBar: AppBar(
        backgroundColor: const Color(0xFFFFFFFF),
        title: const Text('ADStacks Dashboard'),
        actions: [
          if (isDesktop)
            SizedBox(
              width: 200,
              height: 40,
              child: const SearchBar(
                hintText: 'Search...',
                elevation: WidgetStatePropertyAll(0),
              ),
            ),
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          if (isDesktop)
            IconButton(icon: const Icon(Icons.note_add), onPressed: () {}),
          IconButton(icon: const Icon(Icons.notifications), onPressed: () {}),
          if (isDesktop)
            IconButton(
              icon: const Icon(Icons.power_settings_new),
              onPressed: () {},
            ),
          const CircleAvatar(
            radius: 16,
            backgroundColor: Colors.grey,
            child: Icon(Icons.person, size: 20, color: Colors.white),
          ),
          const SizedBox(width: 8),

          // Button to open right sidebar on mobile
          if (!isDesktop)
            Builder(
              builder: (context) => IconButton(
                icon: const Icon(Icons.menu_open),
                onPressed: () => Scaffold.of(context).openEndDrawer(),
              ),
            ),
          const SizedBox(width: 8),
        ],
      ),
      backgroundColor: Colors.grey.shade300,
      body: SizedBox(
        height: availableHeight,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16.0),
          child: isDesktop
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: screenWidth * 0.20,
                      child: LeftSidebar(
                        selectedIndex: selectedIndex,
                        onNavIndexChanged: (index) {
                          setState(() {
                            selectedIndex = index;
                          });
                        },
                      ),
                    ),
                    // Desktop main content
                    Expanded(
                      child: selectedIndex == 0
                          ? HomeContent(
                              topCreators: topCreators,
                              lineChartData: lineChartData,
                            )
                          : Center(
                              child: Text(
                                'Page $selectedIndex Content',
                                style: const TextStyle(fontSize: 24),
                              ),
                            ),
                    ),
                    // Desktop right side bar
                    SizedBox(
                      width: screenWidth * 0.20,
                      child: const RightSidebar(),
                    ),
                  ],
                )
              : // Mobile main content
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0),
                  child: selectedIndex == 0
                      ? HomeContent(
                          topCreators: topCreators,
                          lineChartData: lineChartData,
                        )
                      : Center(
                          child: Text(
                            'Page $selectedIndex Content',
                            style: const TextStyle(fontSize: 24),
                          ),
                        ),
                ),
        ),
      ),
    );
  }
}

class HomeContent extends StatelessWidget {
  const HomeContent({
    super.key,
    required this.topCreators,
    required this.lineChartData,
  });

  final List<Creator> topCreators;
  final LineChartData lineChartData;

  @override
  Widget build(BuildContext context) {
    final bool isDesktop = MediaQuery.of(context).size.width >= 850;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Center(child: GradTile()),
          const SizedBox(height: 16),

          if (isDesktop)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Expanded(child: ProjectDashboardRow()),
                const SizedBox(width: 8),
                Expanded(
                  child: SecondaryTile(
                    rowHeight: 380.0,
                    content: TopTable(topCreators: topCreators),
                  ),
                ),
              ],
            )
          else
            Column(
              children: [
                const ProjectDashboardRow(),
                const SizedBox(height: 16),
                SecondaryTile(
                  rowHeight: 380.0,
                  content: TopTable(topCreators: topCreators),
                ),
              ],
            ),

          const SizedBox(height: 16),
          ChartTile(lineChartData: lineChartData),
        ],
      ),
    );
  }
}
