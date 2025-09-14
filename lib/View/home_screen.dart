import 'package:flutter/material.dart';
import 'package:website_portfolio/Responsive/responsive.dart';
import 'package:website_portfolio/Utils/color.dart';
import 'package:website_portfolio/View/Component/about_me.dart';
import 'package:website_portfolio/View/Component/contact_form.dart';
import 'package:website_portfolio/View/Component/drawer.dart';
import 'package:website_portfolio/View/Component/footer.dart';
import 'package:website_portfolio/View/Component/profile_intro.dart';
import 'package:website_portfolio/View/Component/recent_projects.dart';
import 'package:website_portfolio/View/Component/social_icons.dart';
import 'package:website_portfolio/View/Component/top_skill.dart';
import 'package:website_portfolio/View/Component/topbar.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final ScrollController _scrollController = ScrollController();
  final GlobalKey<ScaffoldState> _globalKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _globalKey,
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: false,
        title: Text(
          'Alok kumar',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w900,
            color: textColor,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 3,
        actions: [
          Responsive.isMobile(context)
              ? Padding(
                  padding: EdgeInsets.only(right: 13),
                  child: IconButton(
                    onPressed: () {
                      _globalKey.currentState!.openEndDrawer();
                    },
                    icon: Icon(Icons.menu, color: textColor, size: 35),
                  ),
                )
              : TopBar(scrollController: _scrollController),
        ],
      ),
      endDrawer: Responsive.isMobile(context)
          ? MyDrawer(scrollController: _scrollController)
          : null,
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                children: [
                  ProfileIntro(),
                  SizedBox(height: 55),
                  AboutMe(),
                  SizedBox(height: 55),
                  TopSkill(),
                  SizedBox(height: 55),
                  RecentProjects(),
                  SizedBox(height: 55),
                  ContactForm(),
                  SizedBox(height: 55),
                  Footer(),
                  SizedBox(height: 30),
                ],
              ),
            ),
            const SocialIcons()
          ],
        ),
      ),
    );
  }
}
