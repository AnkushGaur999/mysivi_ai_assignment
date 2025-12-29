import 'package:flutter/material.dart';
import 'package:mysivi_ai/src/presentation/views/dashboard/home/users/chat_history_page.dart';
import 'package:mysivi_ai/src/presentation/views/dashboard/home/users/users_page.dart';
import 'package:mysivi_ai/src/presentation/views/dashboard/home/users/widgets/home_tab_bar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with TickerProviderStateMixin, AutomaticKeepAliveClientMixin {
  late final TabController _tabController;


  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverAppBar(
            expandedHeight: 70.0,
            title: HomeTabBar(controller: _tabController),
            pinned: false,
            floating: true,
            backgroundColor: Colors.white,
            foregroundColor: Colors.white,
            snap: true,
            flexibleSpace: FlexibleSpaceBar(
              collapseMode: CollapseMode.pin,
              centerTitle: true,
              titlePadding: const EdgeInsets.only(left: 20, bottom: 16),
            ),
          ),
        ],

        body: TabBarView(
          controller: _tabController,
          children: const [UsersPage(), ChatHistoryPage()],
        ),
      ),
    );
  }
}
