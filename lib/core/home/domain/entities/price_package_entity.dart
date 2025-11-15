class Feature {
  static String design = "Design";
  static String projectManagement = "Project Management";
  static String structure = "Structure";
  static String bathRoomAndPlumbing = "Bathroom & Plumbing";
  static String flooring = "Flooring";
  static String kitchenAndDining = "Kitchen & Dining";
  static String doorWindowsAndRailing = "Door, Windows & Railing";
  static String painting = "Painting";
  static String electrical = "Electrical";
  static String whatsNotIncluded = "What's Not Included";
}

class FeatureSet {
  final Map<String, List<FeatureItem>> features;
  FeatureSet(this.features);
}

class FeatureItem {
  final String? header;
  final String description;
  FeatureItem(this.description, {this.header});
}

class PricePackage {
  final String title;
  final String price;
  final FeatureSet featureSet;
  PricePackage(this.title, this.price, this.featureSet);
}
