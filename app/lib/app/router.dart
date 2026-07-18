import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../features/characters/character_detail_screen.dart';
import '../features/characters/character_edit_screen.dart';
import '../features/characters/character_journey_screens.dart';
import '../features/characters/characters_screen.dart';
import '../features/characters/edit_places_screen.dart';
import '../features/reference/abilities_list_screen.dart';
import '../features/reference/ability_detail_screen.dart';
import '../features/reference/ability_edit_screen.dart';
import '../features/reference/book_detail_screen.dart';
import '../features/reference/book_edit_screen.dart';
import '../features/reference/books_list_screen.dart';
import '../features/reference/journal_detail_screen.dart';
import '../features/reference/journal_edit_screen.dart';
import '../features/reference/journal_entry_edit_screen.dart';
import '../features/reference/journal_entry_screen.dart';
import '../features/reference/journals_list_screen.dart';
import '../features/reference/item_detail_screen.dart';
import '../features/reference/item_edit_screen.dart';
import '../features/reference/item_type_manager_screen.dart';
import '../features/reference/items_list_screen.dart';
import '../features/reference/class_detail_screen.dart';
import '../features/reference/class_edit_screen.dart';
import '../features/reference/classes_list_screen.dart';
import '../features/reference/reference_screen.dart';
import '../features/reference/title_detail_screen.dart';
import '../features/reference/title_edit_screen.dart';
import '../features/reference/titles_list_screen.dart';
import '../features/snapshots/snapshot_detail_screen.dart';
import '../features/snapshots/snapshots_screen.dart';
import '../features/tools/manage_lists_screen.dart';
import '../features/tools/note_detail_screen.dart';
import '../features/tools/note_edit_screen.dart';
import '../features/tools/notes_list_screen.dart';
import '../features/tools/tools_screen.dart';
import '../features/world/location_detail_screen.dart';
import '../features/world/location_edit_screen.dart';
import '../features/world/person_detail_screen.dart';
import '../features/world/person_edit_screen.dart';
import '../features/world/person_route_screen.dart';
import '../features/world/world_screen.dart';
import '../models/enums.dart';
import '../widgets/widgets.dart';

/// `?type=skill|spell|mechanic` → AbilityType (defaults to skill).
AbilityType _abilityType(String? raw) => switch (raw) {
      'spell' => AbilityType.spell,
      'mechanic' => AbilityType.mechanic,
      _ => AbilityType.skill,
    };

/// The persistent 5-tab shell (Chars / World / Ref / Snaps / Tools).
/// `StatefulShellRoute.indexedStack` keeps each branch's navigation + scroll
/// state alive across tab switches, and hosts nested list→detail→edit routes per
/// branch as those land (M4/M5).
final appRouter = GoRouter(
  initialLocation: '/characters',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) => _Shell(shell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [GoRoute(path: '/characters', builder: (_, _) => const CharactersScreen())],
        ),
        StatefulShellBranch(
          routes: [GoRoute(path: '/world', builder: (_, _) => const WorldScreen())],
        ),
        StatefulShellBranch(
          routes: [GoRoute(path: '/reference', builder: (_, _) => const ReferenceScreen())],
        ),
        StatefulShellBranch(
          routes: [GoRoute(path: '/snapshots', builder: (_, _) => const SnapshotsScreen())],
        ),
        StatefulShellBranch(
          routes: [GoRoute(path: '/tools', builder: (_, _) => const ToolsScreen())],
        ),
      ],
    ),
    // Full-screen drill-downs live on the root navigator (over the shell, no bottom nav).
    // `/new` is declared before `/:id` so the literal wins over the param.
    GoRoute(path: '/characters/new', builder: (_, _) => const CharacterEditScreen()),
    GoRoute(
      path: '/characters/:id',
      builder: (context, state) => CharacterDetailScreen(id: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/characters/:id/edit',
      builder: (context, state) => CharacterEditScreen(id: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/characters/:id/home-history',
      builder: (context, state) => HomeHistoryScreen(id: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/characters/:id/places',
      builder: (context, state) => PlacesScreen(id: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/characters/:id/places/edit',
      builder: (context, state) => EditPlacesScreen(id: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/characters/:id/snapshots',
      builder: (context, state) => SnapshotsScreen(characterId: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/snapshots/:id',
      builder: (context, state) => SnapshotDetailScreen(id: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/world/location/new',
      builder: (context, state) => LocationEditScreen(parentId: state.uri.queryParameters['parent']),
    ),
    GoRoute(
      path: '/world/location/:id',
      builder: (context, state) => LocationDetailScreen(id: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/world/location/:id/edit',
      builder: (context, state) => LocationEditScreen(id: state.pathParameters['id']!),
    ),
    GoRoute(path: '/world/person/new', builder: (_, _) => const PersonEditScreen()),
    GoRoute(
      path: '/world/person/:id',
      builder: (context, state) => PersonDetailScreen(id: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/world/person/:id/edit',
      builder: (context, state) => PersonEditScreen(id: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/world/person/:id/route',
      builder: (context, state) => PersonRouteScreen(id: state.pathParameters['id']!),
    ),
    // ---- Reference ----
    GoRoute(path: '/reference/classes', builder: (_, _) => const ClassesListScreen()),
    GoRoute(path: '/reference/class/new', builder: (_, _) => const ClassEditScreen()),
    GoRoute(
      path: '/reference/class/:id',
      builder: (context, state) => ClassDetailScreen(id: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/reference/class/:id/edit',
      builder: (context, state) => ClassEditScreen(id: state.pathParameters['id']!),
    ),
    GoRoute(path: '/reference/titles', builder: (_, _) => const TitlesListScreen()),
    GoRoute(path: '/reference/title/new', builder: (_, _) => const TitleEditScreen()),
    GoRoute(
      path: '/reference/title/:id',
      builder: (context, state) => TitleDetailScreen(id: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/reference/title/:id/edit',
      builder: (context, state) => TitleEditScreen(id: state.pathParameters['id']!),
    ),
    // Skills / Spells / Mechanics all render AbilitiesListScreen, differing only by type.
    GoRoute(path: '/reference/skills', builder: (_, _) => const AbilitiesListScreen(type: AbilityType.skill)),
    GoRoute(path: '/reference/spells', builder: (_, _) => const AbilitiesListScreen(type: AbilityType.spell)),
    GoRoute(path: '/reference/mechanics', builder: (_, _) => const AbilitiesListScreen(type: AbilityType.mechanic)),
    GoRoute(
      path: '/reference/ability/new',
      builder: (context, state) => AbilityEditScreen(initialType: _abilityType(state.uri.queryParameters['type'])),
    ),
    GoRoute(
      path: '/reference/ability/:id',
      builder: (context, state) => AbilityDetailScreen(id: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/reference/ability/:id/edit',
      builder: (context, state) => AbilityEditScreen(id: state.pathParameters['id']!),
    ),
    GoRoute(path: '/reference/items', builder: (_, _) => const ItemsListScreen()),
    GoRoute(path: '/reference/item-types', builder: (_, _) => const ItemTypeManagerScreen()),
    GoRoute(path: '/reference/item/new', builder: (_, _) => const ItemEditScreen()),
    GoRoute(
      path: '/reference/item/:id',
      builder: (context, state) => ItemDetailScreen(id: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/reference/item/:id/edit',
      builder: (context, state) => ItemEditScreen(id: state.pathParameters['id']!),
    ),
    GoRoute(path: '/reference/books', builder: (_, _) => const BooksListScreen()),
    GoRoute(path: '/reference/book/new', builder: (_, _) => const BookEditScreen()),
    GoRoute(
      path: '/reference/book/:id',
      builder: (context, state) => BookDetailScreen(id: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/reference/book/:id/edit',
      builder: (context, state) => BookEditScreen(id: state.pathParameters['id']!),
    ),
    // Journals. Literal `/new` and `/entry/new` are declared before the `:id`/`:eid`
    // params so they win.
    GoRoute(path: '/reference/journals', builder: (_, _) => const JournalsListScreen()),
    GoRoute(path: '/reference/journal/new', builder: (_, _) => const JournalEditScreen()),
    GoRoute(
      path: '/reference/journal/:id',
      builder: (context, state) => JournalDetailScreen(id: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/reference/journal/:id/edit',
      builder: (context, state) => JournalEditScreen(id: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/reference/journal/:jid/entry/new',
      builder: (context, state) => JournalEntryEditScreen(journalId: state.pathParameters['jid']!),
    ),
    GoRoute(
      path: '/reference/journal/:jid/entry/:eid',
      builder: (context, state) =>
          JournalEntryScreen(journalId: state.pathParameters['jid']!, entryId: state.pathParameters['eid']!),
    ),
    GoRoute(
      path: '/reference/journal/:jid/entry/:eid/edit',
      builder: (context, state) =>
          JournalEntryEditScreen(journalId: state.pathParameters['jid']!, entryId: state.pathParameters['eid']!),
    ),
    // ---- Tools ----
    GoRoute(
      path: '/tools/lists',
      builder: (_, state) {
        final t = state.uri.queryParameters['type'];
        AppSettingType? initial;
        for (final e in AppSettingType.values) {
          if (e.name == t) {
            initial = e;
            break;
          }
        }
        return ManageListsScreen(initialType: initial);
      },
    ),
    GoRoute(path: '/tools/notes', builder: (_, _) => const NotesListScreen()),
    GoRoute(path: '/tools/note/new', builder: (_, _) => const NoteEditScreen()),
    GoRoute(
      path: '/tools/note/:id',
      builder: (context, state) => NoteDetailScreen(id: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/tools/note/:id/edit',
      builder: (context, state) => NoteEditScreen(id: state.pathParameters['id']!),
    ),
  ],
);

class _Shell extends StatelessWidget {
  const _Shell({required this.shell});

  final StatefulNavigationShell shell;

  static const _tabs = <NavTab>[
    (icon: LucideIcons.users, label: 'Chars'),
    (icon: LucideIcons.globe, label: 'World'),
    (icon: LucideIcons.bookOpen, label: 'Ref'),
    (icon: LucideIcons.camera, label: 'Snaps'),
    (icon: LucideIcons.wrench, label: 'Tools'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: shell,
      bottomNavigationBar: AppBottomNav(
        activeIndex: shell.currentIndex,
        items: _tabs,
        // Re-tapping the active tab pops it to its branch root (initialLocation).
        onTap: (i) => shell.goBranch(i, initialLocation: i == shell.currentIndex),
      ),
    );
  }
}
