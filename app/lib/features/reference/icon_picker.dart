import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text.dart';

/// Curated Lucide set the user can assign to an item type (C11 · Option B). Keyed
/// by the Lucide name that gets stored on `app_settings.icon`; resolve back with
/// [kLucideIcons]. Ordered by rough theme so the picker reads well.
const Map<String, IconData> kLucideIcons = {
  // weapons & combat
  'sword': LucideIcons.sword, 'swords': LucideIcons.swords, 'axe': LucideIcons.axe,
  'hammer': LucideIcons.hammer, 'shield': LucideIcons.shield, 'shieldHalf': LucideIcons.shieldHalf,
  'target': LucideIcons.target, 'crosshair': LucideIcons.crosshair, 'bomb': LucideIcons.bomb,
  'flame': LucideIcons.flame, 'zap': LucideIcons.zap,
  // wearables
  'shirt': LucideIcons.shirt, 'hardHat': LucideIcons.hardHat, 'crown': LucideIcons.crown,
  'glasses': LucideIcons.glasses, 'footprints': LucideIcons.footprints,
  // magic
  'sparkles': LucideIcons.sparkles, 'wandSparkles': LucideIcons.wandSparkles, 'wand': LucideIcons.wand,
  'star': LucideIcons.star, 'moon': LucideIcons.moon, 'sun': LucideIcons.sun,
  'flaskConical': LucideIcons.flaskConical, 'flaskRound': LucideIcons.flaskRound,
  'testTube': LucideIcons.testTube, 'testTubes': LucideIcons.testTubes,
  'droplet': LucideIcons.droplet, 'droplets': LucideIcons.droplets,
  // gems & materials
  'gem': LucideIcons.gem, 'diamond': LucideIcons.diamond, 'hexagon': LucideIcons.hexagon,
  'pickaxe': LucideIcons.pickaxe, 'anvil': LucideIcons.anvil, 'wrench': LucideIcons.wrench,
  'cog': LucideIcons.cog, 'key': LucideIcons.key, 'lock': LucideIcons.lock, 'link': LucideIcons.link,
  'coins': LucideIcons.coins, 'banknote': LucideIcons.banknote, 'gift': LucideIcons.gift,
  // nature & plants
  'leaf': LucideIcons.leaf, 'flower': LucideIcons.flower, 'flower2': LucideIcons.flower2,
  'sprout': LucideIcons.sprout, 'clover': LucideIcons.clover, 'treePine': LucideIcons.treePine,
  'treeDeciduous': LucideIcons.treeDeciduous, 'wheat': LucideIcons.wheat, 'mountain': LucideIcons.mountain,
  // food
  'apple': LucideIcons.apple, 'cherry': LucideIcons.cherry, 'carrot': LucideIcons.carrot,
  'beef': LucideIcons.beef, 'drumstick': LucideIcons.drumstick, 'egg': LucideIcons.egg,
  'fish': LucideIcons.fish, 'milk': LucideIcons.milk, 'coffee': LucideIcons.coffee,
  'cookie': LucideIcons.cookie, 'cake': LucideIcons.cake, 'candy': LucideIcons.candy,
  'soup': LucideIcons.soup, 'salad': LucideIcons.salad, 'pizza': LucideIcons.pizza,
  // scrolls & books
  'scroll': LucideIcons.scroll, 'scrollText': LucideIcons.scrollText, 'book': LucideIcons.book,
  'bookOpen': LucideIcons.bookOpen, 'feather': LucideIcons.feather, 'penTool': LucideIcons.penTool,
  // creatures
  'cat': LucideIcons.cat, 'dog': LucideIcons.dog, 'bird': LucideIcons.bird, 'bug': LucideIcons.bug,
  'rabbit': LucideIcons.rabbit, 'snail': LucideIcons.snail, 'turtle': LucideIcons.turtle,
  'shell': LucideIcons.shell, 'skull': LucideIcons.skull, 'ghost': LucideIcons.ghost,
  // misc
  'heart': LucideIcons.heart, 'compass': LucideIcons.compass, 'map': LucideIcons.map,
  'mapPin': LucideIcons.mapPin, 'tent': LucideIcons.tent, 'bell': LucideIcons.bell,
  'eye': LucideIcons.eye, 'flag': LucideIcons.flag, 'pyramid': LucideIcons.pyramid,
  'box': LucideIcons.box, 'boxes': LucideIcons.boxes, 'package': LucideIcons.package,
  'circle': LucideIcons.circle, 'square': LucideIcons.square, 'triangle': LucideIcons.triangle,
};

/// Resolve a stored icon name to its glyph (null when unset/unknown).
IconData? lucideIconByName(String? name) => name == null ? null : kLucideIcons[name];

/// Pick a Lucide icon for an item type. Returns the icon NAME (stored on
/// `app_settings.icon`), '' to clear it, or null if dismissed.
Future<String?> showIconPickerSheet(BuildContext context, {String? selected, Color color = AppColors.accent}) {
  return showModalBottomSheet<String>(
    context: context,
    backgroundColor: AppColors.surface,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
    builder: (ctx) => _IconPickerSheet(selected: selected, color: color),
  );
}

class _IconPickerSheet extends StatefulWidget {
  const _IconPickerSheet({this.selected, required this.color});
  final String? selected;
  final Color color;

  @override
  State<_IconPickerSheet> createState() => _IconPickerSheetState();
}

class _IconPickerSheetState extends State<_IconPickerSheet> {
  String _q = '';

  @override
  Widget build(BuildContext context) {
    final entries = kLucideIcons.entries
        .where((e) => _q.trim().isEmpty || e.key.toLowerCase().contains(_q.trim().toLowerCase()))
        .toList();
    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.8),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 8, 6),
            child: Row(children: [
              Text('Choose an icon', style: AppText.cinzel(16, color: AppColors.accent)),
              const Spacer(),
              TextButton(onPressed: () => Navigator.pop(context, ''), child: Text('Clear', style: AppText.body.copyWith(color: AppColors.textDim))),
              IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(LucideIcons.x, size: 18, color: AppColors.textDim)),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(color: AppColors.bg, borderRadius: BorderRadius.circular(8), border: Border.all(color: AppColors.hairline)),
              child: TextField(
                onChanged: (v) => setState(() => _q = v),
                cursorColor: AppColors.accent,
                style: const TextStyle(fontSize: 14, color: AppColors.text),
                decoration: const InputDecoration(
                  isDense: true,
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 10),
                  hintText: 'Search icons…',
                  hintStyle: TextStyle(fontSize: 14, color: AppColors.textMuted),
                ),
              ),
            ),
          ),
          Flexible(
            child: GridView.count(
              crossAxisCount: 6,
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 16),
              children: [
                for (final e in entries)
                  GestureDetector(
                    onTap: () => Navigator.pop(context, e.key),
                    child: Container(
                      margin: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: e.key == widget.selected ? AppColors.tint(widget.color, 0.18) : AppColors.card,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: e.key == widget.selected ? widget.color : Colors.transparent),
                      ),
                      child: Icon(e.value, size: 22, color: e.key == widget.selected ? widget.color : AppColors.textDim),
                    ),
                  ),
              ],
            ),
          ),
        ]),
      ),
    );
  }
}
