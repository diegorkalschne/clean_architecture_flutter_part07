class Endpoints {
  static String get baseUrl {
    return 'https://football-standings-api.vercel.app';
  }

  static String get getLeagues => '$baseUrl/leagues';

  static String getSeasonsByLeague(String leagueId) => '$baseUrl/leagues/$leagueId/seasons';

  static String getStandingsByLeague(String leagueId) => '$baseUrl/leagues/$leagueId/standings';
}
