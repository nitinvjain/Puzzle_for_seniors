import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../config/leaderboard_config.dart';
import '../../../config/senior_strings.dart';
import '../../../data/leaderboard_api.dart';
import '../../../providers/leaderboard_provider.dart';
import '../../../utils/design_system.dart';
import '../../core/juice/game_scaffold.dart';

/// The top ten, fetched when the screen opens.
///
/// Nothing here is live and nothing polls. It is a list somebody chose to
/// look at, and it is stale the moment it is drawn, which is fine.
class LeaderboardScreen extends ConsumerStatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  ConsumerState<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends ConsumerState<LeaderboardScreen> {
  Future<List<LeaderboardEntry>?>? _future;

  @override
  void initState() {
    super.initState();
    _future = LeaderboardApi.top();
  }

  void _again() {
    setState(() {
      _future = LeaderboardApi.top();
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final s = SeniorStrings.of(context);
    final mine = ref.watch(leaderboardProvider).publicName.trim();

    return GameScaffold(
      title: s.ladderTitle,
      subtitle: s.ladderSubtitle,
      body: SafeArea(
        child: FutureBuilder<List<LeaderboardEntry>?>(
          future: _future,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            final entries = snapshot.data;
            if (entries == null) {
              return _message(scheme, s.ladderUnreachable, onRetry: _again, s: s);
            }
            if (entries.isEmpty) {
              return _message(scheme, s.ladderEmpty, onRetry: _again, s: s);
            }
            return ListView(
              padding: const EdgeInsets.all(DesignSystem.spaceMD),
              children: [
                for (final entry in entries) _row(scheme, entry, mine),
                const SizedBox(height: DesignSystem.spaceLG),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _row(ColorScheme scheme, LeaderboardEntry entry, String mine) {
    // Matched on the name, which is all the ladder returns. Two people who
    // picked the same name would both be marked; harmless, and the
    // alternative is publishing the device id, which is not.
    final isMine = mine.isNotEmpty && entry.name.trim() == mine;
    final accent = isMine ? DesignSystem.gameAmber : scheme.onSurface;

    return Padding(
      padding: const EdgeInsets.only(bottom: DesignSystem.spaceSM),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: DesignSystem.spaceMD,
          vertical: DesignSystem.spaceMD,
        ),
        decoration: BoxDecoration(
          color: isMine
              ? DesignSystem.gameAmber.withValues(alpha: 0.16)
              : scheme.surface,
          borderRadius: BorderRadius.circular(DesignSystem.radiusMD),
          border: Border.all(
            color: isMine
                ? DesignSystem.gameAmber
                : scheme.onSurface.withValues(alpha: 0.3),
            width: isMine ? 2.5 : 2.0,
          ),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 44,
              child: Text(
                '${entry.place}',
                style: TextStyle(
                  fontFamily: 'Geist',
                  fontFamilyFallback: DesignSystem.devanagariFallback,
                  fontSize: DesignSystem.fontSizeLG,
                  fontWeight: FontWeight.w900,
                  color: scheme.onSurface.withValues(alpha: 0.5),
                ),
              ),
            ),
            Expanded(
              child: Text(
                entry.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontFamily: 'Geist',
                  fontFamilyFallback: DesignSystem.devanagariFallback,
                  fontSize: DesignSystem.fontSizeMD,
                  fontWeight: FontWeight.w800,
                  color: accent,
                ),
              ),
            ),
            const SizedBox(width: DesignSystem.spaceSM),
            Text(
              '${entry.xp}',
              style: TextStyle(
                fontFamily: 'Geist',
                fontFamilyFallback: DesignSystem.devanagariFallback,
                fontSize: DesignSystem.fontSizeMD,
                fontWeight: FontWeight.w900,
                color: accent,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _message(
    ColorScheme scheme,
    String text, {
    required VoidCallback onRetry,
    required SeniorStrings s,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(DesignSystem.spaceLG),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              text,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: DesignSystem.fontSizeMD,
                fontWeight: FontWeight.w700,
                color: scheme.onSurface.withValues(alpha: 0.75),
              ),
            ),
            const SizedBox(height: DesignSystem.spaceMD),
            TextButton(onPressed: onRetry, child: Text(s.ladderRetry)),
          ],
        ),
      ),
    );
  }
}
