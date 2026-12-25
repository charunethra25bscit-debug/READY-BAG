import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';

class _BagGuideItem {
  const _BagGuideItem({
    required this.name,
    required this.category,
    required this.whatToPrepare,
    required this.whyImportant,
    required this.icon,
    this.isEssential = true,
  });

  final String name;
  final String category;
  final String whatToPrepare;
  final String whyImportant;
  final IconData icon;
  final bool isEssential;
}

const List<String> _guideCategories = [
  'All',
  'Water & Food',
  'First Aid & Medical',
  'Tools & Power',
  'Documents & Cash',
  'Clothing & Shelter',
  'Hygiene & Sanitation',
];

const List<_BagGuideItem> _bagGuideItems = [
  _BagGuideItem(
    name: 'Drinking Water',
    category: 'Water & Food',
    whatToPrepare:
        'At least 3 liters per person per day for 3 days (9L total per person). Store in sealed, food-grade bottles.',
    whyImportant:
        'Municipal water lines often fail or become contaminated after earthquakes and floods. Hydration is the top survival priority.',
    icon: Icons.water_drop_rounded,
  ),
  _BagGuideItem(
    name: 'Non-Perishable Food',
    category: 'Water & Food',
    whatToPrepare:
        '3-day supply of ready-to-eat items: energy bars, dry fruits, nuts, biscuits, and canned meals with pull-tabs.',
    whyImportant:
        'Provides reliable calories without cooking, electricity, or refrigeration during outages or shelter stays.',
    icon: Icons.restaurant_rounded,
  ),
  _BagGuideItem(
    name: 'ORS / Electrolyte Packets',
    category: 'Water & Food',
    whatToPrepare: '6 to 10 sealed Oral Rehydration Salt packets per person.',
    whyImportant:
        'Rapidly prevents dangerous dehydration during heatwaves, physical exertion, or waterborne illness.',
    icon: Icons.science_rounded,
  ),
  _BagGuideItem(
    name: 'First Aid Kit',
    category: 'First Aid & Medical',
    whatToPrepare:
        'Sterile gauze, adhesive bandages, antiseptic wipes, medical tape, pain relievers, and burn cream in a waterproof pouch.',
    whyImportant:
        'Ambulances can be delayed during major disasters. Immediate basic treatment prevents infection and controls minor bleeding.',
    icon: Icons.medical_services_rounded,
  ),
  _BagGuideItem(
    name: 'Prescription Medications',
    category: 'First Aid & Medical',
    whatToPrepare:
        'A 7-day backup supply of daily medicines (asthma inhalers, insulin, blood pressure meds) plus a copy of prescriptions.',
    whyImportant:
        'Pharmacies may close for days after severe events; skipping critical medications can become life-threatening.',
    icon: Icons.medication_rounded,
  ),
  _BagGuideItem(
    name: 'N95 Respirator Masks',
    category: 'First Aid & Medical',
    whatToPrepare:
        'At least 4 properly fitting N95 or P100 masks per family member.',
    whyImportant:
        'Filters out harmful wildfire smoke, earthquake dust, and airborne debris that irritate lungs or trigger asthma.',
    icon: Icons.masks_rounded,
  ),
  _BagGuideItem(
    name: 'LED Flashlight / Headlamp',
    category: 'Tools & Power',
    whatToPrepare:
        'One durable water-resistant LED flashlight or hands-free headlamp per person.',
    whyImportant:
        'Enables safe evacuation in dark buildings or night outages without fire hazards from open-flame candles.',
    icon: Icons.flashlight_on_rounded,
  ),
  _BagGuideItem(
    name: 'Power Bank & Batteries',
    category: 'Tools & Power',
    whatToPrepare:
        'A fully charged 10,000+ mAh power bank with charging cables, plus spare AA/AAA batteries in a dry zip bag.',
    whyImportant:
        'Keeps mobile phones, radios, and flashlights powered so you can receive emergency alerts and call for help.',
    icon: Icons.battery_charging_full_rounded,
  ),
  _BagGuideItem(
    name: 'Emergency Signal Whistle',
    category: 'Tools & Power',
    whatToPrepare: 'One loud, pea-less whistle clipped to each bag or lanyard.',
    whyImportant:
        'Carries much farther than shouting and saves energy when signaling rescuers through dust, smoke, or rubble.',
    icon: Icons.campaign_rounded,
  ),
  _BagGuideItem(
    name: 'Weather Radio',
    category: 'Tools & Power',
    whatToPrepare:
        'A compact battery-powered or hand-crank AM/FM weather radio.',
    whyImportant:
        'Delivers official government updates and evacuation orders even when cellular networks and Wi-Fi are down.',
    icon: Icons.radio_rounded,
    isEssential: false,
  ),
  _BagGuideItem(
    name: 'Important Documents',
    category: 'Documents & Cash',
    whatToPrepare:
        'Waterproof pouch holding photocopies of IDs, passports, insurance policies, property deeds, and medical records (plus encrypted USB/digital backup).',
    whyImportant:
        'Speeds up access to emergency relief aid, medical care, insurance claims, and identity verification.',
    icon: Icons.folder_shared_rounded,
  ),
  _BagGuideItem(
    name: 'Emergency Cash',
    category: 'Documents & Cash',
    whatToPrepare:
        'Enough small-denomination bills and coins to cover 3 days of transport, food, and essentials.',
    whyImportant:
        'ATMs and digital payment terminals frequently fail when power grids or internet lines go offline.',
    icon: Icons.payments_rounded,
  ),
  _BagGuideItem(
    name: 'Warm Clothes & Sturdy Shoes',
    category: 'Clothing & Shelter',
    whatToPrepare:
        'One full change of weather-appropriate clothing, extra socks, rain poncho, and closed-toe sturdy shoes.',
    whyImportant:
        'Protects against cold, rain, broken glass, nails, and sharp debris during evacuation and cleanup.',
    icon: Icons.checkroom_rounded,
  ),
  _BagGuideItem(
    name: 'Thermal Emergency Blanket',
    category: 'Clothing & Shelter',
    whatToPrepare: 'One lightweight compact Mylar foil blanket per person.',
    whyImportant:
        'Retains up to 90% of body heat to prevent hypothermia and shock while taking up almost no bag space.',
    icon: Icons.bed_rounded,
  ),
  _BagGuideItem(
    name: 'Sanitizer & Wet Wipes',
    category: 'Hygiene & Sanitation',
    whatToPrepare:
        'Travel-size alcohol hand sanitizer, soap bar, moist wipes, tissues, and toothbrush/paste.',
    whyImportant:
        'Maintains hygiene when running water is scarce, greatly reducing the spread of infections in shelters.',
    icon: Icons.clean_hands_rounded,
  ),
  _BagGuideItem(
    name: 'Heavy-Duty Garbage Bags',
    category: 'Hygiene & Sanitation',
    whatToPrepare: '5 to 10 strong trash bags with plastic zip ties.',
    whyImportant:
        'Useful for sanitation waste, waterproofing electronics/clothes, or makeshift rain protection.',
    icon: Icons.delete_outline_rounded,
    isEssential: false,
  ),
];

class EmergencyBagGuideScreen extends StatefulWidget {
  const EmergencyBagGuideScreen({super.key});

  @override
  State<EmergencyBagGuideScreen> createState() =>
      _EmergencyBagGuideScreenState();
}

class _EmergencyBagGuideScreenState extends State<EmergencyBagGuideScreen> {
  String _selectedCategory = 'All';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final filtered = _selectedCategory == 'All'
        ? _bagGuideItems
        : _bagGuideItems
            .where((item) => item.category == _selectedCategory)
            .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Emergency Bag Guide')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        AppTheme.navyDark,
                        AppTheme.navyPrimary,
                        AppTheme.navyLight,
                      ],
                    ),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons.backpack_rounded,
                        color: Colors.white,
                        size: 32,
                      ),
                      SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'The 72-Hour Ready Bag Rule',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            SizedBox(height: 3),
                            Text(
                              'Pack essentials for 3 days in a lightweight waterproof bag stored near an exit. Check expiry dates every 6 months.',
                              style: TextStyle(
                                color: Color(0xFFDBEAFE),
                                fontSize: 12,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 46,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    for (final category in _guideCategories)
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(category),
                          selected: _selectedCategory == category,
                          onSelected: (_) =>
                              setState(() => _selectedCategory = category),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
                  itemCount: filtered.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final item = filtered[index];
                    return Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: AppTheme.navyTint,
                                    borderRadius: BorderRadius.circular(13),
                                  ),
                                  child: Icon(
                                    item.icon,
                                    color: AppTheme.navyPrimary,
                                    size: 22,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.name,
                                        style: theme.textTheme.titleSmall
                                            ?.copyWith(
                                              fontWeight: FontWeight.w800,
                                            ),
                                      ),
                                      Text(
                                        item.category,
                                        style: theme.textTheme.labelSmall
                                            ?.copyWith(
                                              color: theme
                                                  .colorScheme
                                                  .onSurfaceVariant,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: item.isEssential
                                        ? AppTheme.navyPrimary.withValues(
                                            alpha: 0.1,
                                          )
                                        : AppTheme.lightGreyBg,
                                    borderRadius: BorderRadius.circular(99),
                                  ),
                                  child: Text(
                                    item.isEssential
                                        ? 'Essential'
                                        : 'Recommended',
                                    style: TextStyle(
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.w700,
                                      color: item.isEssential
                                          ? AppTheme.navyPrimary
                                          : AppTheme.slateMuted,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            _DetailBlock(
                              label: 'What to prepare',
                              text: item.whatToPrepare,
                              icon: Icons.inventory_2_outlined,
                              color: AppTheme.infoBlue,
                            ),
                            const SizedBox(height: 8),
                            _DetailBlock(
                              label: 'Why it is important',
                              text: item.whyImportant,
                              icon: Icons.verified_user_outlined,
                              color: AppTheme.safeGreen,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DetailBlock extends StatelessWidget {
  const _DetailBlock({
    required this.label,
    required this.text,
    required this.icon,
    required this.color,
  });

  final String label;
  final String text;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 8),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: theme.textTheme.bodySmall?.copyWith(
                  height: 1.4,
                  color: theme.colorScheme.onSurface,
                ),
                children: [
                  TextSpan(
                    text: '$label: ',
                    style: TextStyle(fontWeight: FontWeight.w800, color: color),
                  ),
                  TextSpan(text: text),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
