import 'package:flutter/material.dart';

class BlogsTab extends StatelessWidget {
  const BlogsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [

              /// TAB BAR
              Container(
                height: 70,
                child: TabBar(
                  isScrollable: true,
                  indicatorColor: Colors.green,
                  indicatorWeight: 3,
                  labelColor: Colors.black,
                  unselectedLabelColor: Colors.grey,
                  tabs: const [
                    _TabItem(icon: Icons.school, title: "Beginning"),
                    _TabItem(icon: Icons.auto_graph, title: "Algo"),
                    _TabItem(icon: Icons.show_chart, title: "Signals"),
                    _TabItem(icon: Icons.hub, title: "Bridge"),
                    _TabItem(icon: Icons.help_outline, title: "FAQ's"),
                  ],
                ),
              ),

              /// TAB CONTENT
              Expanded(
                child: TabBarView(
                  children: [
                    Container(color: Colors.red),
                    Container(color: Colors.blue),
                    Container(color: Colors.green),
                    Container(color: Colors.orange),
                    Container(color: Colors.purple),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  final IconData icon;
  final String title;

  const _TabItem({
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Tab(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 22),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }
}