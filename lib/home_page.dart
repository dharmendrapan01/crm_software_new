import 'package:crm_software/qualified_list.dart';
import 'package:crm_software/reminder_page.dart';
import 'package:crm_software/screen/menue_page.dart';
import 'package:crm_software/sms_call.dart';
import 'package:crm_software/user_preference.dart';
import 'package:crm_software/webmissed_call.dart';
import 'package:crm_software/website_rec_call.dart';
import 'package:crm_software/whatsapp_page.dart';
import 'package:crm_software/widgets/bottom_menue.dart';
import 'package:crm_software/widgets/header_first.dart';
import 'package:crm_software/widgets/header_section.dart';
import 'package:crm_software/widgets/my_drawer.dart';
import 'package:flutter/material.dart';
import 'call_history.dart';
import 'favorite_list.dart';
import 'newlead_page.dart';

class HomePage extends StatefulWidget {
  int tabIndex;
  HomePage({Key? key, required this.tabIndex}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  String userToken = '';
  @override
  void initState() {
    super.initState();
    userToken = UserPreference.getUserToken() ?? '';
  }

  int _selectedIndex = 0;
  void onItemTaped(int index) {
    setState(() {
      _selectedIndex = index;
      if (_selectedIndex == 1) {
        Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => ReminderPage(tabIndex: 0)));
      } else if (_selectedIndex == 2) {
        Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => MenuePage()));
      } else if (_selectedIndex == 3) {
        Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => WhatsappPage()));
      } else if (_selectedIndex == 4) {
        Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => NewleadPage()));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    TabController _tabController =
        TabController(length: 6, initialIndex: widget.tabIndex, vsync: this);

    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.green),
        elevation: 0,
        toolbarHeight: 45.0,
        backgroundColor: Colors.white,
        flexibleSpace: SafeArea(
          child: HeaderFirst(),
        ),
      ),
      drawer: MyDrawer(),
      body: SafeArea(
        child: Column(
          children: [
            HeaderSection(),
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              elevation: 5,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TabBar(
                  indicator: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.orange,
                  ),
                  controller: _tabController,
                  isScrollable: true,
                  labelPadding: EdgeInsets.symmetric(horizontal: 20),
                  tabs: [
                    Tab(
                        child:
                            Text('ALL', style: TextStyle(color: Colors.black))),
                    Tab(
                        child: Text('FAVORITE',
                            style: TextStyle(color: Colors.black))),
                    Tab(
                        child: Text('QUALIFIED',
                            style: TextStyle(color: Colors.black))),
                    Tab(
                        child: Text('WEB. RECEIVED',
                            style: TextStyle(color: Colors.black))),
                    Tab(
                        child: Text('WEB. MISSED',
                            style: TextStyle(color: Colors.black))),
                    Tab(
                        child: Text('SMS CALL',
                            style: TextStyle(color: Colors.black))),
                  ],
                ),
              ),
            ),
            Flexible(
              child: TabBarView(
                controller: _tabController,
                children: [
                  AllCallHistory(),
                  FavoriteList(),
                  QualifiedList(),
                  WebsiteRecCall(),
                  WebMissedCall(),
                  SmsCall(),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomMenu(
        selectedIndex: 0,
      ),
    );
  }

  Widget bodySection(tabIndex) {
    TabController _tabController =
        TabController(length: 6, initialIndex: tabIndex ?? 0, vsync: this);
    return Column(
      children: [
        Card(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 5,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: TabBar(
              indicator: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.orange,
              ),
              controller: _tabController,
              isScrollable: true,
              labelPadding: EdgeInsets.symmetric(horizontal: 20),
              tabs: [
                Tab(child: Text('ALL', style: TextStyle(color: Colors.black))),
                Tab(
                    child: Text('FAVORITE',
                        style: TextStyle(color: Colors.black))),
                Tab(
                    child: Text('QUALIFIED',
                        style: TextStyle(color: Colors.black))),
                Tab(
                    child: Text('WEB. RECEIVED',
                        style: TextStyle(color: Colors.black))),
                Tab(
                    child: Text('WEB. MISSED',
                        style: TextStyle(color: Colors.black))),
                Tab(
                    child: Text('SMS CALL',
                        style: TextStyle(color: Colors.black))),
              ],
            ),
          ),
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              AllCallHistory(),
              FavoriteList(),
              QualifiedList(),
              WebsiteRecCall(),
              WebMissedCall(),
              SmsCall(),
            ],
          ),
        ),
      ],
    );
  }
// ...existing code...
}
