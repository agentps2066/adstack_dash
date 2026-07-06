import 'package:flutter/material.dart';

const List<String> workspaceList = [
  'Workspace 1',
  'Workspace 2',
  'Workspace 3',
];

class LeftSidebar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onNavIndexChanged;
  final bool isMobile;

  const LeftSidebar({
    super.key,
    required this.selectedIndex,
    required this.onNavIndexChanged,
    this.isMobile = false,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(8),
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.red,
            ),
            child: const Icon(Icons.dashboard, size: 20, color: Colors.white),
          ),
          const Divider(
            height: 40,
            color: Colors.grey,
            thickness: 1,
            indent: 20,
            endIndent: 20,
          ),
          const CircleAvatar(
            radius: 40,
            backgroundColor: Colors.blueAccent,
            child: Icon(Icons.person, size: 40, color: Colors.white),
          ),
          const SizedBox(height: 10),
          const Text(
            'User Name',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.purple, width: 1),
            ),
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 32.0, vertical: 4.0),
              child: Text('Admin', style: TextStyle(fontSize: 14)),
            ),
          ),
          const Divider(
            height: 40,
            color: Colors.grey,
            thickness: 1,
            indent: 20,
            endIndent: 20,
          ),

          if (!isMobile) ...[
            ListTile(
              selected: selectedIndex == 0,
              selectedTileColor: Colors.grey.shade300,
              leading: const Icon(Icons.home, size: 32),
              title: const Text('Home'),
              onTap: () => onNavIndexChanged(0), // Home index = 0
            ),
            ListTile(
              selected: selectedIndex == 1,
              selectedTileColor: Colors.grey.shade300,
              focusColor: Colors.blueAccent,
              leading: const Icon(Icons.people, size: 32),
              title: const Text('Employees'),
              onTap: () => onNavIndexChanged(1), // Employees index = 1
            ),
            ListTile(
              selected: selectedIndex == 2,
              selectedTileColor: Colors.grey.shade300,
              leading: const Icon(Icons.assignment_turned_in_sharp, size: 32),
              title: const Text('Attendance'),
              onTap: () => onNavIndexChanged(2), // Attendance index = 2
            ),
            ListTile(
              selected: selectedIndex == 3,
              selectedTileColor: Colors.grey.shade300,
              leading: const Icon(Icons.summarize, size: 32),
              title: const Text('Summary'),
              onTap: () => onNavIndexChanged(3), // Summary index = 3
            ),
            ListTile(
              selected: selectedIndex == 4,
              selectedTileColor: Colors.grey.shade300,
              leading: const Icon(Icons.info, size: 32),
              title: const Text('Information'),
              onTap: () => onNavIndexChanged(4), // Information index = 4
            ),
          ],

          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              const Text(
                'WORKSPACES',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              IconButton(icon: const Icon(Icons.add), onPressed: () {}),
            ],
          ),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: workspaceList.length,
              itemBuilder: (context, index) {
                final workspace = workspaceList[index];
                return ExpansionTile(
                  title: Text(workspace, style: const TextStyle(fontSize: 14)),
                  children: [
                    ListTile(title: const Text('Project 1'), onTap: () {}),
                    ListTile(title: const Text('Project 2'), onTap: () {}),
                  ],
                );
              },
            ),
          ),
          const Divider(
            height: 20,
            color: Colors.grey,
            thickness: 1,
            indent: 20,
            endIndent: 20,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16.0, bottom: 16.0),
            child: Column(
              children: [
                TextButton.icon(
                  style: TextButton.styleFrom(
                    minimumSize: const Size(double.infinity, 48),
                    alignment: Alignment.centerLeft,
                    foregroundColor: Colors.black87,
                  ),
                  icon: const Icon(Icons.settings),
                  label: const Text('Settings'),
                  onPressed: () {},
                ),
                TextButton.icon(
                  style: TextButton.styleFrom(
                    minimumSize: const Size(double.infinity, 48),
                    alignment: Alignment.centerLeft,
                    foregroundColor: Colors.redAccent,
                  ),
                  icon: const Icon(Icons.logout),
                  label: const Text('Logout'),
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
