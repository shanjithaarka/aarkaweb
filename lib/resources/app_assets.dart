class AppAssets {
  AppAssets._();
  static const logoPath = "assets/logo.svg";

  // New single video files - browser will choose based on codec support
  // Note: WebM is 8.5 MB, MP4 is 17 MB - browser will prefer WebM if supported
  static const heroVideoWebm = "assets/hero.webm";
  static const heroVideoMp4 = "assets/hero.mp4";

  // Backup: Old multi-part video logic (commented out)
  // static const heroPart1 = "assets/part_one.webm";
  // static const heroPart2 = "assets/part_two.webm";
  // static const heroPart3 = "assets/part_three.webm";
  // static const heroPart4 = "assets/part_four.webm";
  // static const heroPart5 = "assets/part_five.webm";
  // static const heroPart6 = "assets/part_six.webm";
  // static const heroPart7 = "assets/part_seven.webm";
  static const logoGlbModel = "logo.glb";
  static const apartmentEntranceWithRoom = "apartment_entrance_with_room.glb";
  static const engineersImage = "assets/images/engineers.webp";
  static const goldenApartmentImage = "assets/images/golden_apartment.webp";
  static const goldenCholapuramImage = "assets/images/golden_cholapuram.webp";
  static const monolithsImage = "monoliths.webp";
  static const sirensImage = "sirens.webp";
  static const emeraldImage = "emerald.webp";
  static const celestialImage = "celestial.webp";
  static const arcadianImage = "arcadian.webp";
}
