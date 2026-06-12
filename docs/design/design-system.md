# RPG Character Tracker — Design System & Screen Inventory

Mobile app design (Flutter target, 375x812 base viewport). Dark RPG aesthetic, card-based layout.
Each HTML file in this folder is one standalone mobile screen.

## Design tokens

### Colors
| Token | Hex | Usage |
|---|---|---|
| --bg | #1a1b2e | App background |
| --surface | #232541 | Nav bars, form fields, search bars |
| --card | #2a2d52 | Cards (primary container) |
| --card-hover | #323668 | Card pressed/hover state |
| --accent | #c9a84c | Gold — titles, tier badges, primary buttons, FAB |
| --accent-dim | #a8893f | Gold dim — avatars, borders |
| --text | #e8e6df | Primary text |
| --text-dim | #9895a8 | Secondary text |
| --text-muted | #6b6880 | Tertiary text, section labels |
| --hp / --loc-color | #4aba7a | Green — HP bars, locations, success |
| --mp | #5b8dee | Blue — MP bars, class tags |
| --danger | #e05656 | Red — delete, remove actions |
| --skill-color | #1D9E75 | Teal — skills (internal abilities) |
| --spell-color | #7F77DD | Purple — spells (cast abilities) |
| --people-color | #e0894a | Orange — notable people |

### Stat colors
STR #e05656 (red) · AGI #4aba7a (green) · INT #5b8dee (blue) · WIS #c9a84c (gold) · END #e0894a (orange)

### Default rarity colors (user-editable via RGB picker)
Common #9895a8 · Uncommon #4aba7a · Rare #5b8dee · Epic #7F77DD · Legendary #c9a84c · Mythic #e05656 · Divine #e0894a

### Typography
- Display/headers: Cinzel (serif, 500/700) — screen titles, character names, stat values
- Body: Nunito (sans, 400/600/700) — everything else

### Shape & spacing
- Card radius: 14px; small elements: 10px; chips: 20px (pill)
- Card padding: 14px; compact cards: 10-12px
- Bottom nav: 56px, 5 tabs: Chars / World / Ref / Snaps / Tools

## Recurring components
- **Filter chip rows**: labeled rows (Class/Tier/Book/etc.), pill chips, active = gold tint
- **Cards**: dark card bg, 14px radius; ability cards have a 3px colored left border (teal=skill, purple=spell)
- **Tier badge**: gold pill "Tier 2" + level progress bar (x/100)
- **Tags**: small rounded badges, tinted bg at ~15% opacity of their color
- **Stat grid**: 3-column grid of stat cards (value in Cinzel + uppercase label)
- **FAB**: 48px gold rounded square, bottom right
- **Pie chart**: species demographics (conic gradient)
- **RGB color picker**: gradient area + R/G/B sliders + hex readout + preview swatch

## Screens
| File | Screen |
|---|---|
| 01_character_detail.html | Character sheet: tier progress, details (species/age/home), stat grid, equipment w/ rarity badges, skills (teal), spells (purple) |
| 02_world_locations.html | World tab: hierarchical location tree (City > District > Shop) with indentation, type filters |
| 03_location_detail.html | Location sheet: description, achievement tags, demographics pie chart, nested areas, notable people, resident characters |
| 04_notable_people_list.html | Notable people: filters by location/species/has-sheet |
| 05_notable_person_npc.html | NPC detail (Remi): details grid, location breadcrumb, description, no character sheet |
| 06_notable_person_with_sheet.html | Person detail (Lola): same + highlighted link card to full character sheet |
| 07_settings_rarity_color_picker.html | Settings: tabbed list manager (rarities/materials/types/species), drag-to-reorder, RGB color picker |
| 08_edit_location_species_autocomplete.html | Edit form: species autocomplete with "create new" option, demographics %, achievements |

## Notes for recreation
- This is a native mobile app (Flutter), not a website — design for 375-430px width
- Skills and spells are visually distinct everywhere: teal vs purple
- Rarity colors are user-defined and applied dynamically to badges
- All list screens follow the same pattern: search bar > filter chip rows > results count > cards
