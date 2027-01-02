/// Where the leaderboard lives, and whether there is one at all.
///
/// Both values are blank in the repository and have to be filled in before
/// anything reaches the network. That is deliberate: until they are set,
/// [isConfigured] is false, the toggle does not appear in settings, and not
/// one line of the networking code can run. Anyone who builds this fork
/// without a server of their own gets the app exactly as it was.
///
/// The key below is a Supabase *anon* key, which is designed to be published
/// inside client apps -- it grants only what the table's row-level security
/// policies allow. It is not a secret, and it could not be one: this app is
/// GPL-3.0 and its source is public, so anything compiled into it is public
/// too. What protects the table is the policies, not the key.
///
/// The SQL that creates the table and those policies is in
/// `docs/leaderboard.md`.
library;

class LeaderboardConfig {
  /// The Supabase project URL, e.g. https://abcdefgh.supabase.co
  static const String url = String.fromEnvironment(
    'FURSATGANJ_LEADERBOARD_URL',
    defaultValue: '',
  );

  /// The project's anon (publishable) key.
  static const String anonKey = String.fromEnvironment(
    'FURSATGANJ_LEADERBOARD_KEY',
    defaultValue: '',
  );

  /// How many places the ladder shows.
  static const int topN = 10;

  /// The largest score the app will send. The table refuses anything above
  /// this as well, which is the half that matters -- this check only saves a
  /// pointless request.
  static const int maxPlausibleXp = 5000000;

  /// Nothing touches the network unless both values are set.
  static bool get isConfigured => url.isNotEmpty && anonKey.isNotEmpty;
}
