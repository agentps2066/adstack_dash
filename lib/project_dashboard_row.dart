import 'package:flutter/material.dart';

class ProjectDashboardRow extends StatefulWidget {
  const ProjectDashboardRow({super.key});

  @override
  State<ProjectDashboardRow> createState() => _ProjectDashboardRowState();
}

class _ProjectDashboardRowState extends State<ProjectDashboardRow> {
  int? _selectedCardIndex;

  @override
  Widget build(BuildContext context) {
    var screenWidth = MediaQuery.of(context).size.width;
    bool isDesktop = screenWidth >= 850;

    double rowHeight = 380.0;
    double tileWidth = isDesktop ? (screenWidth * 0.5) : double.infinity;

    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
      clipBehavior: Clip.antiAlias,
      child: Container(
        width: tileWidth,
        height: rowHeight,
        color: const Color.fromARGB(255, 24, 0, 82),
        // Outer spacing
        padding: const EdgeInsets.fromLTRB(16.0, 24.0, 16.0, 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'All Projects',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15.0),
                child: ListView.builder(
                  itemCount: 6,
                  itemBuilder: (context, index) {
                    final isSelected = _selectedCardIndex == index;

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedCardIndex = isSelected ? null : index;
                        });
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        curve: Curves.bounceIn,
                        margin: isSelected
                            ? const EdgeInsets.symmetric(
                                vertical: 4.0,
                                horizontal: 0,
                              )
                            : const EdgeInsets.symmetric(
                                vertical: 6.0,
                                horizontal: 8.0,
                              ),
                        padding: const EdgeInsets.all(8.0),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? Colors.red.shade900
                              : Colors.white12,
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: Row(
                            children: [
                              Container(
                                width: 36,
                                height: 36,
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? Colors.white
                                      : Colors.blue,
                                  borderRadius: BorderRadius.circular(6.0),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Project ${index + 1}',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 13,
                                      ),
                                    ),
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Flexible(
                                          fit: FlexFit.loose,
                                          child: Text(
                                            'Desc XYZ ${index + 1}',
                                            style: const TextStyle(
                                              color: Colors.white60,
                                              fontSize: 11,
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                        const SizedBox(width: 6),
                                        const CircleAvatar(
                                          radius: 2,
                                          backgroundColor: Colors.white60,
                                          child: SizedBox.shrink(),
                                        ),
                                        const SizedBox(width: 6),
                                        GestureDetector(
                                          onTap: () {},
                                          child: const Text(
                                            'See project details',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 11,
                                              decoration:
                                                  TextDecoration.underline,
                                              decorationColor: Colors.white,
                                              decorationThickness: 2,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              isSelected
                                  ? IconButton(
                                      icon: const Icon(
                                        Icons.edit,
                                        color: Colors.white,
                                      ),
                                      onPressed: () {},
                                    )
                                  : const SizedBox.shrink(),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
