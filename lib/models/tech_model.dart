class TechModel {
  final String id;
  final String title;
  final String description;
  final String categoryKey;
  final List<TechPageModel> pages;

  const TechModel({
    required this.id,
    required this.title,
    required this.description,
    required this.categoryKey,
    required this.pages,
  });

  int get lessonCount => pages.length;

  int get totalPointCount =>
      pages.fold(0, (total, page) => total + page.points.length);

  int get estimatedMinutes => (lessonCount * 3) + totalPointCount;

  String get difficultyLabel {
    if (lessonCount >= 9 || totalPointCount >= 30) {
      return 'Advanced';
    }
    if (lessonCount >= 8 || totalPointCount >= 22) {
      return 'Intermediate';
    }
    return 'Beginner';
  }

  String get categoryLabel {
    switch (categoryKey) {
      case 'mobile':
        return 'Mobile';
      case 'frontend':
        return 'Frontend';
      case 'backend':
        return 'Backend';
      case 'testing':
        return 'Testing';
      case 'devops':
        return 'DevOps';
      case 'language':
        return 'Language';
      default:
        return 'General';
    }
  }
}

class TechPageModel {
  final String title;
  final String summary;
  final List<String> points;
  final String? codeExample;

  const TechPageModel({
    required this.title,
    required this.summary,
    required this.points,
    this.codeExample,
  });
}
