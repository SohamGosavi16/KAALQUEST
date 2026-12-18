/// Server-side single source of truth for level and rank progression.
int computeLevelFromXp(int totalXp) {
  if (totalXp <= 0) return 1;
  return (totalXp ~/ 250) + 1;
}

/// Computes the explorer rank title from [level].
String computeRankTitle(int level) {
  if (level >= 20) return 'Grand Historian';
  if (level >= 15) return 'Heritage Master';
  if (level >= 10) return 'Chronicle Keeper';
  if (level >= 6) return 'Lore Seeker';
  if (level >= 3) return 'Field Explorer';
  return 'Novice Explorer';
}
