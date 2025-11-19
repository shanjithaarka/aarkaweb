import 'package:aarkaweb/utils/size_helpers.dart';
import 'package:dartz/dartz.dart' as z;
import 'package:flutter/material.dart';

class PartialVerticalScrollWidget extends StatefulWidget {
  const PartialVerticalScrollWidget({super.key});

  @override
  State<PartialVerticalScrollWidget> createState() =>
      _PartialVerticalScrollWidgetState();
}

List<z.Tuple3<String, String, String>> items = [
  z.Tuple3(
    "images/buildings/image_one.webp",
    "Building 1",
    "Description 1: A beautiful building with modern architecture.",
  ),
  z.Tuple3(
    "images/buildings/image_two.webp",
    "Building 1",
    "Description 1: A beautiful building with modern architecture.",
  ),
  z.Tuple3(
    "images/buildings/image_three.webp",
    "Building 1",
    "Description 1: A beautiful building with modern architecture.",
  ),
  z.Tuple3(
    "images/buildings/image_four.webp",
    "Building 2",
    "Description 2: A stunning skyscraper with a glass facade.",
  ),
  z.Tuple3(
    "images/buildings/image_five.webp",
    "Building 3",
    "Description 3: A cozy cottage in the countryside.",
  ),
  z.Tuple3(
    "images/buildings/image_six.webp",
    "Building 4",
    "Description 4: A luxurious villa with a private pool.",
  ),
  z.Tuple3(
    "images/buildings/image_seven.webp",
    "Building 5",
    "Description 5: A historic mansion with classic design elements.",
  ),
  z.Tuple3(
    "images/buildings/image_eight.webp",
    "Building 6",
    "Description 6: A modern office building with eco-friendly design.",
  ),
  z.Tuple3(
    "images/buildings/image_nine.webp",
    "Building 7",
    "Description 7: A charming townhouse in a bustling city.",
  ),
  z.Tuple3(
    "images/buildings/image_ten.webp",
    "Building 8",
    "Description 8: A serene lakeside cabin with stunning views.",
  ),
  z.Tuple3(
    "images/buildings/image_eleven.webp",
    "Building 9",
    "Description 9: A grand palace with intricate architecture.",
  ),
  z.Tuple3(
    "images/buildings/image_twelve.webp",
    "Building 10",
    "Description 10: A futuristic skyscraper with cutting-edge technology.",
  ),
  z.Tuple3(
    "images/buildings/image_thirteen.webp",
    "Building 11",
    "Description 11: A quaint bungalow surrounded by lush greenery.",
  ),
  z.Tuple3(
    "images/buildings/image_fourteen.webp",
    "Building 12",
    "Description 12: A luxurious penthouse with panoramic city views.",
  ),
  z.Tuple3(
    "images/buildings/image_fifteen.webp",
    "Building 13",
    "Description 13: A historic castle with timeless elegance.",
  ),
  z.Tuple3(
    "images/buildings/image_sixteen.webp",
    "Building 14",
    "Description 14: A minimalist home with sleek, modern design.",
  ),
];

List<z.Tuple3<String, String, String>> projectData = [
  // Modern Apartments / Residential Buildings
  z.Tuple3(
    "images/buildings/image_one.webp",
    "Adityaram Heights",
    "Luxury apartments designed for modern urban living.",
  ),
  z.Tuple3(
    "images/buildings/image_two.webp",
    "SkyVista Residences",
    "Live above the skyline with unmatched elegance.",
  ),
  z.Tuple3(
    "images/buildings/image_three.webp",
    "Elysium Enclave",
    "Where comfort meets contemporary design.",
  ),
  z.Tuple3(
    "images/buildings/image_four.webp",
    "SereneSquare",
    "Peaceful homes surrounded by green calm.",
  ),
  z.Tuple3(
    "images/buildings/image_five.webp",
    "The Urban Crest",
    "Modern architecture redefining city life.",
  ),

  // Villas / Premium Homes
  z.Tuple3(
    "images/buildings/image_six.webp",
    "Aurum Villa",
    "Experience golden moments in every corner.",
  ),
  z.Tuple3(
    "images/buildings/image_seven.webp",
    "Casa Del Sol",
    "A home filled with sunshine and style.",
  ),
  z.Tuple3(
    "images/buildings/image_eight.webp",
    "Magnolia Manor",
    "Timeless charm blended with modern comfort.",
  ),
  z.Tuple3(
    "images/buildings/image_nine.webp",
    "The Haven",
    "A peaceful retreat crafted for your family.",
  ),
  z.Tuple3(
    "images/buildings/image_ten.webp",
    "Vista Verde Villa",
    "Nature and luxury in perfect harmony.",
  ),

  // Commercial / Office Buildings
  z.Tuple3(
    "images/buildings/image_eleven.webp",
    "Orion Tower",
    "A bold statement for tomorrow's business leaders.",
  ),
  z.Tuple3(
    "images/buildings/image_twelve.webp",
    "Vertex Square",
    "Where innovation meets architectural brilliance.",
  ),
  z.Tuple3(
    "images/buildings/image_thirteen.webp",
    "Infinity Plaza",
    "Designed for success, built for the future.",
  ),
  z.Tuple3(
    "images/buildings/image_fourteen.webp",
    "Axis Corporate Hub",
    "Empowering businesses through elegant spaces.",
  ),
  z.Tuple3(
    "images/buildings/image_fifteen.webp",
    "Nova One",
    "A modern landmark for forward-thinking enterprises.",
  ),
];

List<String> content = [
  "Proven Track Record\nChoose a builder with years of successful projects and satisfied clients.",
  "Quality Construction\nLook for a team that uses high-grade materials and ensures attention to detail at every stage.",
  "Transparent Process\nThe right builder keeps you informed with clear timelines, budgets, and progress updates.",
  "Expert Team\nSkilled architects, engineers, and craftsmen make all the difference in project execution.",
  "Reliable Support\nChoose someone who communicates clearly and responds quickly to your needs.",
  "Innovation & Design\nModern techniques, creative layouts, and energy-efficient designs set top builders apart.",
  "Legal & Safety Compliance\nEnsure your builder follows all local regulations and safety standards.",
  "Sustainability\nEco-friendly materials and sustainable construction methods add long-term value.",
  "Value for Money\nA good builder balances cost, quality, and aesthetics for maximum return on investment.",
  "Why Us\nWe combine experience, innovation, and integrity to deliver homes and spaces that truly last.",
  "Our Promise\nOn-time delivery, transparent pricing, and quality you can trust.",
];

class _PartialVerticalScrollWidgetState
    extends State<PartialVerticalScrollWidget> {
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final bool isMobile = isMobileView(context);
    final bool isTablet = isTabletView(context);
    final double heightFlex = 150;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: width * 0.1),
      height: getHeight(context, percent: heightFlex),
      child: Stack(
        children: [
          Row(
            children: [
              Expanded(
                flex: 1,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 50.0),
                  child: Center(
                    child: Column(
                      children:
                          content
                              .map(
                                (e) => Expanded(
                                  flex: 1,
                                  child: SelectableText(
                                    e,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize:
                                          isMobile
                                              ? 12
                                              : isTablet
                                              ? 14
                                              : 16,
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                    ),
                  ),
                ),
              ),
              Expanded(flex: 1, child: Container()),
            ],
          ),

          ListView(
            children:
                projectData
                    .map(
                      (e) => Row(
                        children: [
                          Expanded(flex: 1, child: Container()),
                          Expanded(
                            flex: 1,
                            child: DisplayDescriptionOnHover(
                              item: e,
                              isMobileView: isMobile,
                              isTabletView: isTablet,
                            ),
                          ),
                        ],
                      ),
                    )
                    .toList(),
          ),
        ],
      ),
    );
  }
}

class DisplayDescriptionOnHover extends StatefulWidget {
  const DisplayDescriptionOnHover({
    super.key,
    // required this.child,
    this.heightFlex = 50,
    required this.item,
    this.isMobileView = false,
    this.isTabletView = false,
  });
  final bool isMobileView;
  final bool isTabletView;
  final double heightFlex;
  final z.Tuple3<String, String, String> item;
  // final Widget child;

  @override
  State<DisplayDescriptionOnHover> createState() =>
      _DisplayDescriptionOnHoverState();
}

class _DisplayDescriptionOnHoverState extends State<DisplayDescriptionOnHover> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    final contentHeight =
        (MediaQuery.of(context).size.height * widget.heightFlex / 100) *
        (widget.isMobileView
            ? 0.4
            : widget.isTabletView
            ? 0.6
            : 1);
    final Widget child = Image.asset(
      "assets/${widget.item.value1}",
      fit: BoxFit.cover,
      width: double.infinity,
      height: contentHeight,
    );
    final double titleFontSize =
        widget.isMobileView
            ? 16
            : widget.isTabletView
            ? 20
            : 24;
    final double descFontSize =
        widget.isMobileView
            ? 10
            : widget.isTabletView
            ? 12
            : 14;
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: GestureDetector(
        onTapDown: (_) => setState(() => isHovered = true),
        onTapUp: (_) => setState(() => isHovered = false),
        child: Container(
          height: contentHeight,
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.shade300, width: 2),
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            children: [
              TweenAnimationBuilder<double>(
                tween: Tween<double>(begin: 1.0, end: isHovered ? 1.75 : 1.0),
                duration: const Duration(milliseconds: 600),
                curve: Curves.easeInOut,
                builder: (context, value, child) {
                  return Transform(
                    origin: Offset(100, contentHeight / 2),
                    transform:
                        Matrix4.identity()
                          ..setEntry(3, 2, 0.001)
                          ..scale(value),
                    child: child,
                  );
                },
                child: child,
              ),

              if (isHovered)
                Positioned.fill(
                  child: Container(
                    color: Colors.black.withOpacity(0.5),
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SelectableText(
                              widget.item.value2,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: titleFontSize,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SelectableText(
                              widget.item.value3,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: descFontSize,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
