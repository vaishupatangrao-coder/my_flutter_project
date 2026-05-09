class VideoTutorialModel {
  final String id;
  final String techId;
  final String technologyTitle;
  final String title;
  final String description;
  final String youtubeQuery;
  final String levelLabel;
  final String durationLabel;
  final String videoId;

  const VideoTutorialModel({
    required this.id,
    required this.techId,
    required this.technologyTitle,
    required this.title,
    required this.description,
    required this.youtubeQuery,
    required this.levelLabel,
    required this.durationLabel,
    required this.videoId,
  });

  Uri get youtubeSearchUri => Uri.https(
    'www.youtube.com',
    '/results',
    {'search_query': youtubeQuery},
  );
}
