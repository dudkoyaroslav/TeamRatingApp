

## Added features (Auth, Weights, Matches, CSV)
- Firebase Auth (email/password)
- Weighted criteria configuration
- Matches with per-player ratings
- CSV export via Storage Access Framework (creates `team_ratings.csv`)

### Firestore structure
matches (collection)
  - {matchId}: { opponent, date, note }
  - ratings (subcollection)
      - {playerId}: { technique, physics, teamwork, avg, weightedAvg, ts, matchId }

players (collection)
  - {playerId}: { name, number, avg, weightedAvg }
