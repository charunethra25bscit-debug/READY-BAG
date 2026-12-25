import '../models/kit_item.dart';

const List<String> kKitCategories = [
  'Water & Food',
  'First Aid & Medical',
  'Tools & Power',
  'Documents & Cash',
  'Clothing & Shelter',
  'Hygiene & Sanitation',
];

List<KitItem> createDefaultKitItems() => const [
  KitItem(
    id: 'water',
    name: 'Drinking water (3L per person/day)',
    category: 'Water & Food',
    quantityHint: '3 days',
  ),
  KitItem(
    id: 'food',
    name: 'Non-perishable ready-to-eat food',
    category: 'Water & Food',
    quantityHint: '3 days',
  ),
  KitItem(
    id: 'ors',
    name: 'ORS / electrolyte rehydration packets',
    category: 'Water & Food',
    quantityHint: '6+ packets',
  ),
  KitItem(
    id: 'can_opener',
    name: 'Manual can opener & utensils',
    category: 'Water & Food',
    quantityHint: '1 set',
    isEssential: false,
  ),
  KitItem(
    id: 'first_aid',
    name: 'First aid kit (bandages, gauze, antiseptic)',
    category: 'First Aid & Medical',
    quantityHint: '1 kit',
  ),
  KitItem(
    id: 'meds',
    name: 'Personal prescription medications',
    category: 'First Aid & Medical',
    quantityHint: '7 days',
  ),
  KitItem(
    id: 'masks',
    name: 'N95 / dust respirator masks',
    category: 'First Aid & Medical',
    quantityHint: '4+ masks',
  ),
  KitItem(
    id: 'gloves',
    name: 'Disposable nitrile gloves & scissors',
    category: 'First Aid & Medical',
    quantityHint: '2 pairs',
    isEssential: false,
  ),
  KitItem(
    id: 'flashlight',
    name: 'LED flashlight / headlamp',
    category: 'Tools & Power',
    quantityHint: '1–2 units',
  ),
  KitItem(
    id: 'batteries',
    name: 'Extra batteries & charged power bank',
    category: 'Tools & Power',
    quantityHint: '10,000+ mAh',
  ),
  KitItem(
    id: 'whistle',
    name: 'Emergency signal whistle',
    category: 'Tools & Power',
    quantityHint: '1 per person',
  ),
  KitItem(
    id: 'radio',
    name: 'Battery or hand-crank weather radio',
    category: 'Tools & Power',
    quantityHint: '1 unit',
    isEssential: false,
  ),
  KitItem(
    id: 'multitool',
    name: 'Multi-tool & duct tape',
    category: 'Tools & Power',
    quantityHint: '1 set',
    isEssential: false,
  ),
  KitItem(
    id: 'docs',
    name: 'ID copies, insurance & medical records',
    category: 'Documents & Cash',
    quantityHint: 'Waterproof bag',
  ),
  KitItem(
    id: 'cash',
    name: 'Small-denomination emergency cash',
    category: 'Documents & Cash',
    quantityHint: '3 days',
  ),
  KitItem(
    id: 'contacts_card',
    name: 'Printed emergency contact & map card',
    category: 'Documents & Cash',
    quantityHint: '1 card',
  ),
  KitItem(
    id: 'clothes',
    name: 'Change of warm clothes & sturdy shoes',
    category: 'Clothing & Shelter',
    quantityHint: '1 set',
  ),
  KitItem(
    id: 'blanket',
    name: 'Thermal emergency blanket / poncho',
    category: 'Clothing & Shelter',
    quantityHint: '1 per person',
  ),
  KitItem(
    id: 'sanitizer',
    name: 'Hand sanitizer, soap & wet wipes',
    category: 'Hygiene & Sanitation',
    quantityHint: 'Travel size',
  ),
  KitItem(
    id: 'trash_bags',
    name: 'Heavy-duty garbage bags & ties',
    category: 'Hygiene & Sanitation',
    quantityHint: '5+ bags',
    isEssential: false,
  ),
];
