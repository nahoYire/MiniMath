class UserProgress {
  int stars = 0;
  int medals = 0;
  int totalActivitiesCompleted = 0;
  Map<String, int> moduleProgress = {
    'math': 0,
    'shapes': 0,
    'colors': 0,
    'games': 0,
  };
  List<String> unlockedCharacters = ['Elfy'];

  UserProgress();

  factory UserProgress.fromJson(Map<String, dynamic> json) {
    return UserProgress()
      ..stars = json['stars'] ?? 0
      ..medals = json['medals'] ?? 0
      ..totalActivitiesCompleted = json['totalActivitiesCompleted'] ?? 0
      ..moduleProgress = Map<String, int>.from(json['moduleProgress'] ?? {})
      ..unlockedCharacters = List<String>.from(json['unlockedCharacters'] ?? ['Elfy']);
  }

  Map<String, dynamic> toJson() => {
    'stars': stars,
    'medals': medals,
    'totalActivitiesCompleted': totalActivitiesCompleted,
    'moduleProgress': moduleProgress,
    'unlockedCharacters': unlockedCharacters,
  };

  void addStars(int count) {
    stars += count;
    if (stars >= 10) {
      medals++;
      stars = stars % 10;
    }
  }

  void completeActivity(String module) {
    totalActivitiesCompleted++;
    moduleProgress[module] = (moduleProgress[module] ?? 0) + 1;
  }
}
