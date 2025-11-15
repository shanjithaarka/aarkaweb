import 'package:aarkaweb/core/commons/ad_manager.dart';
import 'package:aarkaweb/core/commons/app_bar.dart';
import 'package:aarkaweb/core/commons/drawer.dart';
import 'package:aarkaweb/core/commons/footer/footer.dart';
import 'package:aarkaweb/core/home/presentation/widgets/aarka_carousel/aarka_carousel_widget.dart';
import 'package:aarkaweb/core/home/presentation/widgets/chat/simple_chat_widget.dart';
import 'package:aarkaweb/core/home/presentation/widgets/hero/hero_widget.dart';
import 'package:aarkaweb/core/home/presentation/widgets/partial_vertical_scroll_widget/partial_vertical_scroll_widget.dart';
import 'package:aarkaweb/core/home/presentation/widgets/price_packages/aarka_price_packages_widget.dart';
import 'package:aarkaweb/core/home/presentation/widgets/project_cat_cards/project_cat_cards_widget.dart';
import 'package:aarkaweb/core/home/presentation/widgets/property_entrance/property_entrance_widget.dart';
import 'package:aarkaweb/di/injection.dart';
import 'package:aarkaweb/utils/size_helpers.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final AdManager adManager;

  @override
  void initState() {
    super.initState();
    adManager = getIt<AdManager>();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Set context after dependencies are available
    adManager.setContext(context);
  }

  @override
  Widget build(BuildContext context) {
    final double spacerHeight = isMobileView(context) ? 50 : 100;
    final spacer = SizedBox(height: spacerHeight);

    return Scaffold(
      appBar: buildAppBar(context),
      endDrawer: endDrawer(context),
      body: ListView(
        children: [
          HeroWidget(),
          PropertyEntranceWidget(),
          AarkaCarousel(),
          ProjectCatCardsWidget(),
          SelectableText(
            "Fix your home plan today",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),

          AarkaPricePackagesWidget(),
          spacer,
          SelectableText(
            "Try the All New AarKA AI Assistant",
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          spacer,
          SimpleChatWidget(),
          spacer,
          SelectableText(
            "Why Aarka Matters to your Home?",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          spacer,
          PartialVerticalScrollWidget(),
          spacer,
          Footer(),
        ],
      ),
    );
  }
}
