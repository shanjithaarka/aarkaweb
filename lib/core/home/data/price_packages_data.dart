import 'package:aarkaweb/core/home/domain/entities/price_package_entity.dart';

class PricePackageData {
  static List<PricePackage> getAllPackages() {
    return [standardPackage, premiumPackage, ultraLuxuryPackage];
  }

  static PricePackage basicPackage = PricePackage(
    "Basic Package",
    "1999",
    FeatureSet({
      Feature.design: [
        FeatureItem("SCHEME DRAWING : ALL FLOORS (2D)"),
        FeatureItem("ELEVATION DESIGN : (3D)"),
      ],
      Feature.projectManagement: [
        FeatureItem("One Visit Per Day", header: "Site Engineer :"),
        FeatureItem("Visit site Once in a Week", header: "Project Manager :"),
        FeatureItem(
          "Access to APP for Site Status update.",
          header: "Android/IOS App :",
        ),
      ],
      Feature.structure: [
        FeatureItem("Upto 2 feet", header: "Basement Height :"),
        FeatureItem("550D", header: "Steel :"),
        FeatureItem(
          "For Partition walls. 8-Inch Thick Exterior Walls | 4 Inch Thick Inner Walls",
          header: "AAC :",
        ),
        FeatureItem("Shankar, Maha, Dalmia", header: "Cement :"),
        FeatureItem("Blockwork & All Masonry Works", header: "M Sand :"),
        FeatureItem("Plastering Works", header: "P Sand :"),
        FeatureItem("M20 (Manual Mix)", header: "Concrete Grade :"),
        FeatureItem("10 Feet", header: "Ceiling Height :"),
        FeatureItem("As per Standard", header: "Steel Reinforcement :"),
        FeatureItem(
          "3 Feet Height | 4\" Thick (Only for Floor with Headroom)",
          header: "Parapet Wall :",
        ),
      ],
      Feature.bathRoomAndPlumbing: [
        FeatureItem(
          "Upto 7' Height. Size 2'X1' Vitrified Tile. Upto ₹40/Sqft",
          header: "Wall Tiles :",
        ),
        FeatureItem(
          "Cera | Upto ₹12000 Per Bathroom | Floor Mounted EWC, Wall Mounted Wash Basin, Pillar Tap, Health Faucet, Shower Set, 2-in-1 Wall Mixer",
          header: "Bath & CP Fittings :",
        ),
        FeatureItem(
          "Inner CPVC, Outer PVC. Brands: Any ISI Brand",
          header: "Plumbing Pipes & Fittings :",
        ),
        FeatureItem(
          "1000 litres Sintex | 3 Layered | UV Protected | White Colour",
          header: "Overhead Tank :",
        ),
      ],
      Feature.flooring: [
        FeatureItem(
          "2'X2' | Vitrified Tiles Upto ₹45/Sqft. Anuj / Sparrow",
          header: "Living, Dining, Bedrooms & Kitchen :",
        ),
        FeatureItem("Size 1'X1' | Upto 35/Sqft", header: "Balcony & Utility :"),
        FeatureItem("Size 1'X1' Tile : Upto ₹35/sqft", header: "Staircase :"),
        FeatureItem(
          "1'X1' Parking Tile | Upto ₹35/Sqft",
          header: "Car Parking :",
        ),
        FeatureItem(
          "Screed Concreting with Waterproofing",
          header: "Terrace Flooring :",
        ),
      ],
      Feature.kitchenAndDining: [
        FeatureItem(
          "Vitrified Tile (2'X1') | Upto ₹45/Sqft",
          header: "Wall Tile :",
        ),
        FeatureItem("Upto ₹900 / No", header: "Sink Faucet :"),
        FeatureItem(
          "Stainless Steel single bowl Upto ₹2800",
          header: "Kitchen Sink :",
        ),
        FeatureItem("Wall Mounted Wash Basin", header: "Dining :"),
        FeatureItem("Upto ₹90/Sqft", header: "Kitchen Granite Top :"),
      ],
      Feature.doorWindowsAndRailing: [
        FeatureItem(
          "Malaysian Teak Door & Teak Frame | 32mm Thickness | 5\"X3\" Thick Frame | 7' Height 3.5 Feet Width",
          header: "Main Door :",
        ),
        FeatureItem(
          "White Panel Door | Sal Wood Frame | 7'X3'",
          header: "Room Doors :",
        ),
        FeatureItem("PVC Door | 7'X2.5'", header: "Bathroom Door :"),
        FeatureItem(
          "Aluminium Sliding window | Max 4' X 4' | One Window Per Room | 5mm Clear Glass",
          header: "Windows :",
        ),
        FeatureItem("MS Railing", header: "Staircase Railing :"),
        FeatureItem("MS Railing", header: "Balcony Railing :"),
      ],
      Feature.painting: [
        FeatureItem(
          "2 coats of Wall Putty | Any ISI Brand",
          header: "Inner Wall Putty :",
        ),
        FeatureItem(
          "1 coat of Primer | 2 coats of Tractor emulsion | Any ISI Brand",
          header: "Wall Painting :",
        ),
        FeatureItem(
          "1 coat of Primer | 2 coats of Tractor emulsion | Any ISI Brand",
          header: "Ceiling Painting :",
        ),
        FeatureItem(
          "1 coat of Primer | 2 Coats of Ace | Any ISI Brand",
          header: "Exterior Paint :",
        ),
      ],
      Feature.electrical: [
        FeatureItem("Wires – Essar"),
        FeatureItem("Switches – Fybros"),
        FeatureItem(
          "2 Switch Box(8-Module). One at Entrance and one at Bed-side",
          header: "Bedroom :",
        ),
        FeatureItem(
          "1 Switch Box(Inner) 4-Module, 1 Switch Box(Outer) 3-Module. Point for Heater & Exhaust",
          header: "Bathroom :",
        ),
        FeatureItem("Upto 4 Switch Box (8 Module)", header: "Living Room :"),
        FeatureItem("1 Switch (8-Module)", header: "Dining :"),
        FeatureItem("1 Switch (3-Module)", header: "Pooja :"),
        FeatureItem(
          "3 Switch Box (6 Module). Point for HOB, Chimney, RO",
          header: "Kitchen :",
        ),
        FeatureItem("1 Switch Box (4-Module)", header: "Utility :"),
        FeatureItem("1 for Each Bedroom.", header: "AC Points :"),
        FeatureItem("1 Switch Box (6-Module)", header: "Entrance :"),
        FeatureItem("1 Switch Box (3-Module)", header: "Balconies :"),
      ],
      Feature.whatsNotIncluded: [
        FeatureItem("Compound Wall @ 425/Sqtft & Gate"),
        FeatureItem("Sump & Septic Tank @ 24/Litre"),
        FeatureItem("Lift, Lift Pit and Shaft"),
        FeatureItem("Electricity Connection"),
        FeatureItem("Building Plan Approval"),
        FeatureItem("Elevation Special Materials"),
      ],
    }),
  );

  static PricePackage standardPackage = PricePackage(
    "Standard Package",
    "2099",
    FeatureSet({
      Feature.design: [
        FeatureItem("SCHEME DRAWING : ALL FLOORS (2D)"),
        FeatureItem("ELEVATION DESIGN : (3D)"),
        FeatureItem("HALF LAYOUT : ALL FLOORS (3D)"),
        FeatureItem("ELECTRICAL DRAWINGS : ALL FLOORS (2D)"),
        FeatureItem("PLUMBING DRAWING : ALL FLOORS (2D)"),
        FeatureItem("WORKING DRAWING : ALL FLOORS (2D)"),
      ],
      Feature.projectManagement: [
        FeatureItem(
          "Dedicated Full-Time Site Engineer",
          header: "Site Engineer :",
        ),
        FeatureItem("Daily Site Visit", header: "Project Manager :"),
        FeatureItem(
          "Daily Photo Upload. Project Status Monitoring",
          header: "Android/IOS App :",
        ),
        FeatureItem("Support Till Design Completion", header: "Architect :"),
      ],
      Feature.structure: [
        FeatureItem("Upto 3 feet", header: "Basement Height :"),
        FeatureItem("550D TMT", header: "Steel :"),
        FeatureItem(
          "For Partition walls. 9-Inch Thick Exterior Walls | 4 Inch Thick Inner Walls",
          header: "Chamber Bricks :",
        ),
        FeatureItem("Shankar, Maha, Dalmia", header: "Cement :"),
        FeatureItem("Blockwork & All Masonry Works", header: "M Sand :"),
        FeatureItem("Plastering Works", header: "P Sand :"),
        FeatureItem("M20 | RMC for Roof", header: "Concrete Grade :"),
        FeatureItem("10 Feet", header: "Ceiling Height :"),
        FeatureItem("As per Standard", header: "Steel Reinforcement :"),
        FeatureItem(
          "3' Feet Height | 6\" Thick (Only for Floor with Headroom)",
          header: "Parapet Wall :",
        ),
      ],
      Feature.bathRoomAndPlumbing: [
        FeatureItem(
          "Upto Ceiling (Full Height). Size 2'X2' Vitrified Tile. Upto ₹50/Sqft. 1 Colour for 2 Bathrooms",
          header: "Wall Tiles :",
        ),
        FeatureItem(
          "Parryware | Upto ₹17000 Per Bathroom | Wall Mounted EWC, Wall Mounted Wash Basin, Pillar Tap, Health Faucet, Shower Set, 2-in-1 Wall Mixer.",
          header: "Bath & CP Fittings :",
        ),
        FeatureItem(
          "Inner CPVC, Outer PVC. Brands: Any ISI Brand",
          header: "Plumbing Pipes & Fittings :",
        ),
        FeatureItem(
          "2000 litres Sintex | 3 Layered | UV Protected | White Colour",
          header: "Overhead Tank :",
        ),
      ],
      Feature.flooring: [
        FeatureItem(
          "4'X2' | Vitrified Tiles Upto ₹65/Sqft. 1 Model for Living, Dining and Kitchen. KAG / Sunheart or Equivalent",
          header: "Living, Dining, Bedrooms & Kitchen :",
        ),
        FeatureItem(
          "Size 2'X2' | Upto 50/Sqft | Antiskid",
          header: "Balcony & Utility :",
        ),
        FeatureItem("Full Body Tile : Upto ₹110/sqft", header: "Staircase :"),
        FeatureItem(
          "1'X1' Heavy Duty Tile | Upto ₹50/Sqft",
          header: "Car Parking :",
        ),
        FeatureItem(
          "Screed Concreting with Waterproofing",
          header: "Terrace Flooring :",
        ),
      ],
      Feature.kitchenAndDining: [
        FeatureItem(
          "Vitrified Tile (2'X2') | Upto ₹55/Sqft",
          header: "Wall Tile :",
        ),
        FeatureItem("Upto ₹2000 / No", header: "Sink Faucet :"),
        FeatureItem(
          "Stainless Steel sink with Drain Upto ₹4000",
          header: "Kitchen Sink :",
        ),
        FeatureItem("Wall Mounted Wash Basin", header: "Dining :"),
        FeatureItem("Upto ₹140/Sqft", header: "Kitchen Granite Top :"),
      ],
      Feature.doorWindowsAndRailing: [
        FeatureItem(
          "Malaysian Teak Door & Teak Frame - Readymade | 35mm Thickness | 5\"X3\" Thick Frame | 7' Height 3.5 Feet Width | Upto 22000/nos | 1 Nos only.",
          header: "Main Door :",
        ),
        FeatureItem(
          "Flush Door| Sal Wood Frame | 7'X3'",
          header: "Room Doors :",
        ),
        FeatureItem("WPC Door & Frame | 7'X2.5'", header: "Bathroom Door :"),
        FeatureItem(
          "UPVC Sliding White | Max 5' X 5' | One Window Per Room | 5mm Clear Glass",
          header: "Windows :",
        ),
        FeatureItem("SS 304 Grade Railing", header: "Staircase Railing :"),
        FeatureItem(
          "SS 304 Grade Railing with 8mm Toughened Glass with Posts",
          header: "Balcony Railing :",
        ),
      ],
      Feature.painting: [
        FeatureItem(
          "2 coats of Wall Putty | Nippon",
          header: "Inner Wall Putty :",
        ),
        FeatureItem(
          "1 coat of Primer | 2 coats of Breeze emulsion | Nippon",
          header: "Wall Painting :",
        ),
        FeatureItem(
          "1 coat of Primer | 2 coats of Breeze emulsion | Nippon",
          header: "Ceiling Painting :",
        ),
        FeatureItem(
          "1 coat of Primer | 2 Coats of Sumo Xtra | Nippon",
          header: "Exterior Paint :",
        ),
        FeatureItem(
          "2 Coat of Putty for Front Elevation | Nippon Exterior Putty",
          header: "Elevation Putty :",
        ),
      ],
      Feature.electrical: [
        FeatureItem("Wires – Orbit (FRLS)"),
        FeatureItem("Switches – Legrand"),
        FeatureItem("3 Switch Box(8-Module)", header: "Bedroom :"),
        FeatureItem(
          "1 Switch Box(Inner) 4-Module, 1 Switch Box(Outer) 3-Module. Point for Heater & Exhaust",
          header: "Bathroom :",
        ),
        FeatureItem("Upto 4 Switch Box (8 Module)", header: "Living Room :"),
        FeatureItem("1 Switch (8-Module)", header: "Dining :"),
        FeatureItem("1 Switch (3-Module)", header: "Pooja :"),
        FeatureItem(
          "3 Switch Box (6 Module). Point for HOB, Chimney, RO",
          header: "Kitchen :",
        ),
        FeatureItem("1 Switch Box (4-Module)", header: "Utility :"),
        FeatureItem(
          "1 for Each Bedroom. 1 for Living Room",
          header: "AC Points :",
        ),
        FeatureItem("1 Switch Box (6-Module)", header: "Entrance :"),
        FeatureItem("1 Switch Box (3-Module)", header: "Balconies :"),
      ],
      Feature.whatsNotIncluded: [
        FeatureItem("Compound Wall @ 425/Sqtft & Gate"),
        FeatureItem("Sump & Septic Tank @ 24/Litre"),
        FeatureItem("Lift, Lift Pit and Shaft"),
        FeatureItem("Electricity Connection"),
        FeatureItem("Building Plan Approval"),
        FeatureItem("Elevation Special Materials"),
      ],
    }),
  );

  static PricePackage premiumPackage = PricePackage(
    "Premium Package",
    "2399",
    FeatureSet({
      Feature.design: [
        FeatureItem("SCHEME DRAWING : ALL FLOORS (2D)"),
        FeatureItem("ELEVATION DESIGN : (3D)"),
        FeatureItem("HALF LAYOUT : ALL FLOORS (3D)"),
        FeatureItem("ELECTRICAL DRAWINGS : ALL FLOORS (2D)"),
        FeatureItem("PLUMBING DRAWING : ALL FLOORS (2D)"),
        FeatureItem("WORKING DRAWING : ALL FLOORS (2D)"),
        FeatureItem("SOIL TEST REPORT"),
        FeatureItem("STRUCTURAL DRAWINGS"),
        FeatureItem("FURNITURE LAYOUT : ALL FLOORS (2D)"),
        FeatureItem("ELEVATION DETAIL DRAWING : (2D)"),
      ],
      Feature.projectManagement: [
        FeatureItem(
          "Dedicated Full-Time Site Engineer",
          header: "Site Engineer :",
        ),
        FeatureItem("Daily Site Visit", header: "Project Manager :"),
        FeatureItem(
          "Daily Photo Upload. Project Status Monitoring.",
          header: "Android/IOS App :",
        ),
        FeatureItem(
          "Dedicated Architect through-out the Project. Stage wise Site Visit. Material Selection Support.",
          header: "Architect :",
        ),
      ],
      Feature.structure: [
        FeatureItem("Upto 3.5 feet", header: "Basement Height :"),
        FeatureItem("Vizag / Bharathi / PrimeGold", header: "Steel :"),
        FeatureItem(
          "For Partition walls. 9-Inch Thick Exterior Walls | 4 Inch Thick Inner Walls",
          header: "Wire-Cut Bricks :",
        ),
        FeatureItem("Ramco / Dalmia", header: "Cement :"),
        FeatureItem("Blockwork & All Masonry Works", header: "M Sand :"),
        FeatureItem("Plastering Works", header: "River Sand :"),
        FeatureItem("M20 | RMC for Roof", header: "Concrete Grade :"),
        FeatureItem("10 Feet (FFL to FFL)", header: "Ceiling Height :"),
        FeatureItem(
          "As per AARKA Structural Detailing.",
          header: "Steel Reinforcement :",
        ),
        FeatureItem("3.5' Feet Height | 6\" Thick", header: "Parapet Wall :"),
        FeatureItem("Included (If Required)", header: "RCC Lift Pit :"),
        FeatureItem("Included (If Required)", header: "Lift Pit & Shaft :"),
      ],
      Feature.bathRoomAndPlumbing: [
        FeatureItem(
          "Upto Ceiling (Full Height). 4'X2' Digital Vitrified Tile. Upto ₹85/Sqft",
          header: "Wall Tiles :",
        ),
        FeatureItem(
          "Jaquar | Upto ₹22000 Per Bathroom | Wall Mounted EWC, Wall Mounted Wash Basin, Pillar Tap, Health Faucet, Shower Set, Concealed Wall Mixer.",
          header: "Bath & CP Fittings :",
        ),
        FeatureItem(
          "Inner CPVC, Outer PVC. Brands: Ashirwad / Finolex",
          header: "Plumbing Pipes & Fittings :",
        ),
        FeatureItem(
          "3000 litres Sintex | 5 Layered | UV Protected | White Colour. With Sensor.",
          header: "Overhead Tank :",
        ),
        FeatureItem(
          "Included (If Required)",
          header: "Solar Heater Plumbing Lines :",
        ),
      ],
      Feature.flooring: [
        FeatureItem(
          "4'X2' | Tiles Upto ₹80/Sqft. Somany / Kajaria / KAG / Sunheart",
          header: "Living, Dining, Bedrooms & Kitchen :",
        ),
        FeatureItem("Size 2'X2' | Upto 60/Sqft", header: "Balcony & Utility :"),
        FeatureItem("Granite Upto ₹160/sqft", header: "Staircase :"),
        FeatureItem(
          "2'X2' Heavy Stone| Upto ₹80/Sqft",
          header: "Car Parking :",
        ),
        FeatureItem(
          "White Cooling Tile Size 1'X1' | Anuj | with Waterproofing",
          header: "Terrace Flooring :",
        ),
      ],
      Feature.kitchenAndDining: [
        FeatureItem(
          "Vitrified Tile (4'X2') | Upto ₹65/Sqft",
          header: "Wall Tile :",
        ),
        FeatureItem(
          "Designer Brand | Upto ₹3500 /nos",
          header: "Sink Faucet :",
        ),
        FeatureItem(
          "Quartz Sink with Drain Upto ₹5000",
          header: "Kitchen Sink :",
        ),
        FeatureItem("Wash Basin with Granite Counter", header: "Dining :"),
        FeatureItem("Upto ₹160/Sqft", header: "Kitchen Granite Top :"),
      ],
      Feature.doorWindowsAndRailing: [
        FeatureItem(
          "Ghana Teak Door & Teak Frame | 35mm Thickness | 5\"X3\" Thick Frame | 8' Height 4 Feet Width.",
          header: "Main Door :",
        ),
        FeatureItem(
          "Flush Door with Laminate | Ghana Wood Frame | 7'X3'",
          header: "Room Doors :",
        ),
        FeatureItem("WPC Door & Frame | 7'X2.5'", header: "Bathroom Door :"),
        FeatureItem(
          "UPVC Sliding White - No Restriction on Size and Quantity | 5mm Clear Glass",
          header: "Windows :",
        ),
        FeatureItem("SS 304 Grade Railing", header: "Staircase Railing :"),
        FeatureItem(
          "10mm Full Toughened Glass with 304 Grade Railing.",
          header: "Balcony Railing :",
        ),
      ],
      Feature.painting: [
        FeatureItem(
          "2 coats of Wall Putty | Birla",
          header: "Inner Wall Putty :",
        ),
        FeatureItem(
          "1 coat of Primer | 2 coats of Pro Matex Gold Emulsion | Nippon",
          header: "Wall Painting :",
        ),
        FeatureItem(
          "1 coat of Primer | 2 coats of Pro Matex Gold Emulsion | Nippon",
          header: "Ceiling Painting :",
        ),
        FeatureItem(
          "1 coat of Primer | 2 Coats of Weather bond PRO from Nippon",
          header: "Exterior Paint :",
        ),
        FeatureItem(
          "2 Coat of Putty for Two sides of Elevation | Birla Wallseal Waterproof",
          header: "Elevation Putty :",
        ),
      ],
      Feature.electrical: [
        FeatureItem("Wires – Finolex / Havells (FRLS)"),
        FeatureItem("Switches – GM"),
        FeatureItem(
          "No Restriction on Number of Points. Except for Lifts, DG, Curtain Motors, Swimming Pool, Ro Plant, Pressure Pump, Intercom, Surveillance System, Exterior Light Points, Gate Automation, lightening arrester, Hybrid Solar Heater, Water Fountain, HVAC Systems.",
        ),
        FeatureItem(
          "Electricity Panel Board - Single Service with RLCB - Exterior Grade",
        ),
      ],
      Feature.whatsNotIncluded: [
        FeatureItem("Compound Wall @ 425/Sqtft & Gate"),
        FeatureItem("Sump & Septic Tank @ 24/Litre"),
        FeatureItem("Lift"),
        FeatureItem("Electricity Connection"),
        FeatureItem("Building Plan Approval"),
        FeatureItem("Elevation Special Materials"),
      ],
    }),
  );

  static PricePackage ultraLuxuryPackage = PricePackage(
    "Ultra Luxury",
    "2999",
    FeatureSet({
      Feature.design: [
        FeatureItem("SCHEME DRAWING : ALL FLOORS (2D)"),
        FeatureItem("ELEVATION DESIGN : (3D)"),
        FeatureItem("HALF LAYOUT : ALL FLOORS (3D)"),
        FeatureItem("ELECTRICAL DRAWINGS : ALL FLOORS (2D)"),
        FeatureItem("PLUMBING DRAWING : ALL FLOORS (2D)"),
        FeatureItem("WORKING DRAWING : ALL FLOORS (2D)"),
        FeatureItem("SOIL TEST REPORT"),
        FeatureItem("STRUCTURAL DRAWINGS"),
        FeatureItem("FURNITURE LAYOUT : ALL FLOORS (2D)"),
        FeatureItem("ELEVATION DETAIL DRAWING : (2D)"),
        FeatureItem("SITE ASSESSMENT & SITE PLAN"),
        FeatureItem("INTERIOR VIEWS : ALL FLOORS (3D)"),
        FeatureItem("INTERIOR DETAILING : ALL ROOMS (2D)"),
        FeatureItem("INTERIOR 3D WALK-THROUGH"),
        FeatureItem("APPROVAL DRAWING"),
        FeatureItem("LANDSCAPING ARCHITECTURAL DESIGNS"),
      ],
      Feature.projectManagement: [
        FeatureItem(
          "Dedicated Full-Time Site Engineer",
          header: "Site Engineer :",
        ),
        FeatureItem("Daily Site Visit", header: "Project Manager :"),
        FeatureItem(
          "Daily Photo Upload. Project Status Monitoring",
          header: "Android/IOS App :",
        ),
        FeatureItem(
          "Dedicated Architect. Frequent Site Visit. Material & Brand Selection Support including Interiors and Home Decor.",
          header: "Architect :",
        ),
      ],
      Feature.structure: [
        FeatureItem("Upto 5 feet", header: "Basement Height :"),
        FeatureItem("TATA Steel", header: "Steel :"),
        FeatureItem(
          "For Partition walls. 9-Inch Thick Exterior Walls | 4 Inch Thick Inner Walls",
          header: "Wire-Cut Bricks :",
        ),
        FeatureItem("UltraTech", header: "Cement :"),
        FeatureItem("Blockwork & All Masonry Works", header: "River Sand :"),
        FeatureItem("Plastering Works", header: "River Sand :"),
        FeatureItem("M25 | RMC for Roof", header: "Concrete Grade :"),
        FeatureItem("11 Feet (FFL to FFL)", header: "Ceiling Height :"),
        FeatureItem(
          "1.5times Strength all as per AARKA Structural Drawings and Detailing by AARKA Structural Engineer.",
          header: "Steel Reinforcement :",
        ),
        FeatureItem(
          "3.5' Feet Height | 6\" Thick (Or) Toughened Glass Railing if Required.",
          header: "Parapet Wall :",
        ),
        FeatureItem("Included (If Required)", header: "RCC Lift Pit :"),
        FeatureItem("RCC Concrete Slab for Base"),
        FeatureItem("Included (If Required)", header: "Lift Pit & Shaft :"),
      ],
      Feature.bathRoomAndPlumbing: [
        FeatureItem(
          "Upto Ceiling (Full Height). 4'X2' Vitrified Tile. Upto ₹120/Sqft",
          header: "Wall Tiles :",
        ),
        FeatureItem(
          "Kohler | Upto ₹60000 Per Bathroom | Concealed EWC, Counter Top Wash Basin, Marble Counter Slab, Pillar Tap, Health Faucet, Shower Set, Concealed Wall Mixer.",
          header: "Bath & CP Fittings :",
        ),
        FeatureItem(
          "Inner CPVC, Outer PVC. HDPE flexible pipe. Brands: Ashirwad / Finolex / Jindal",
          header: "Plumbing Pipes & Fittings :",
        ),
        FeatureItem(
          "Upto 6000 litres with Waterproofing.",
          header: "RCC Overhead Tank :",
        ),
        FeatureItem(
          "Included (If Required)",
          header: "Solar Heater Plumbing Lines :",
        ),
      ],
      Feature.flooring: [
        FeatureItem(
          "6'X6' | Quarts Tiles Upto ₹200/Sqft",
          header: "Living, Dining, Bedrooms & Kitchen :",
        ),
        FeatureItem("Size 2'X2' | Upto 60/Sqft", header: "Balcony & Utility :"),
        FeatureItem("Marble Upto ₹350/sqft", header: "Staircase :"),
        FeatureItem("Granite| Upto ₹120/Sqft", header: "Car Parking :"),
        FeatureItem(
          "2'X2' Exterior Grade Vitrified Tile. (Any Grade) | with Waterproofing",
          header: "Terrace Flooring :",
        ),
      ],
      Feature.kitchenAndDining: [
        FeatureItem(
          "Vitrified Designer Tile (4'X2') | Upto ₹125/Sqft",
          header: "Wall Tile :",
        ),
        FeatureItem(
          "Floor Mounter Pull-Out | Upto ₹8000 / No",
          header: "Sink Faucet :",
        ),
        FeatureItem("Multifunction Sink Upto ₹15000", header: "Kitchen Sink :"),
        FeatureItem(
          "Premium Designer Collection Wash Basin with Marble Counter and Designer Tap.",
          header: "Dining :",
        ),
        FeatureItem("Quarts Stone Upto ₹350/Sqft", header: "Kitchen Top :"),
      ],
      Feature.doorWindowsAndRailing: [
        FeatureItem(
          "Designer Wood Door of Height upto 8Feet X 5Feet (or) Security Steel Door of Size (8'X4.5') Pure Stainless Steel with Digital Lock.",
          header: "Main Door :",
        ),
        FeatureItem(
          "Flush Door with Laminate | Ghana Wood Frame | 8'X3.5'",
          header: "Room Doors :",
        ),
        FeatureItem("Water Proof Flush Door with Designer Laminates | 8'X3'"),
        FeatureItem(
          "Openable Type | UPVC Coloured | No Restriction on Size and Quantity | Toughened Glass",
          header: "Windows :",
        ),
        FeatureItem(
          "Toughened Glass with SS or Wood Railing or Aluminium",
          header: "Staircase Railing :",
        ),
        FeatureItem(
          "10mm Full Toughened Glass with Aluminium Railing.",
          header: "Balcony Railing :",
        ),
      ],
      Feature.painting: [
        FeatureItem(
          "2 coats of Wall Putty | Birla",
          header: "Inner Wall Putty :",
        ),
        FeatureItem(
          "1 coat of Primer | 2 coats of Royal Shyne | Asian",
          header: "Wall Painting :",
        ),
        FeatureItem(
          "1 coat of Primer | 2 coats of Royal Shyne | Nippon",
          header: "Ceiling Painting :",
        ),
        FeatureItem(
          "1 coat of Primer | 2 Coats of Apex Ultima ProteK | Asian",
          header: "Exterior Paint :",
        ),
        FeatureItem(
          "2 Coat of Putty for All sides of Elevation | Birla Wallseal Waterproofing",
          header: "Elevation Putty :",
        ),
      ],
      Feature.electrical: [
        FeatureItem("Wires – Finolex / Havells (FRLS)"),
        FeatureItem("Switches – Touch Switches with Glass Plates."),
        FeatureItem(
          "No Restriction on Number of Points. Required power points will be provided for Lifts, DG, Curtain Motors, Swimming Pool, Ro Plant, Pressure Pump, Intercom, Surveillance System, Exterior Light Points, Gate Automation, lightening arrester, Hybrid Solar Heater, Water Fountain, HVAC Systems.",
        ),
        FeatureItem(
          "Electricity Panel Board - Upto 2 Service Connection with RLCB Exterior Grade",
        ),
      ],
      Feature.whatsNotIncluded: [
        FeatureItem("Compound Wall @ 425/Sqtft & Gate"),
        FeatureItem("Sump & Septic Tank @ 24/Litre"),
        FeatureItem("Lift"),
        FeatureItem("Electricity Connection"),
        FeatureItem("Building Plan Approval"),
        FeatureItem("Elevation Special Materials"),
      ],
    }),
  );
}
