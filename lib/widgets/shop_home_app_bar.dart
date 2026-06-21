import 'package:flutter/material.dart';
import 'package:flutter_project_getx/config/theme/theme_style.dart';

class ShopHomeAppBar extends StatelessWidget {
  final VoidCallback? onNotificationPressed;

  const ShopHomeAppBar({super.key, this.onNotificationPressed});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      backgroundColor: Colors.transparent,
      title: Text('Home'),
      centerTitle: true,
      leading: Icon(Icons.menu_rounded),
      actions: [
        IconButton(
          onPressed: onNotificationPressed ?? () {},
          icon: Icon(Icons.notifications),
        ),
      ],
      expandedHeight: 130,
      flexibleSpace: FlexibleSpaceBar(
        expandedTitleScale: 1,
        title: SizedBox(
          height: 50,
          child: SearchBar(
            leading: Icon(Icons.search, color: Colors.grey),
            hintText: 'Search',
          ),
        ),
        titlePadding: EdgeInsets.only(left: 18, right: 18, bottom: 65),
        background: Container(
          decoration: BoxDecoration(
            color: AppTheme.primarySwatch[900],
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(25)),
          ),
        ),
      ),
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(120),
        child: TabBar(
          indicatorWeight: 5,
          indicatorColor: Colors.white,
          tabs: List.generate(
            3,
            (index) => Tab(
              child: Text(
                'Tab1',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
