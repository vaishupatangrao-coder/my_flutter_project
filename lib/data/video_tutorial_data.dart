import '../models/video_tutorial_model.dart';

List<VideoTutorialModel> buildVideoTutorialCatalog() {
  return const [
    VideoTutorialModel(
      id: 'flutter_basics_video',
      techId: 'flutter',
      technologyTitle: 'Flutter',
      title: 'Flutter UI and Navigation',
      description:
          'Beginner-friendly YouTube lessons for widgets, layout, navigation, and app structure.',
      youtubeQuery: 'Flutter UI navigation tutorial for beginners',
      levelLabel: 'Beginner',
      durationLabel: '30+ min',
      videoId: 'fq4N0hgOWzU',
    ),
    VideoTutorialModel(
      id: 'dart_crash_course_video',
      techId: 'dart',
      technologyTitle: 'Dart',
      title: 'Dart Crash Course',
      description:
          'Quick video lessons covering variables, functions, classes, null safety, and async.',
      youtubeQuery: 'Dart programming crash course null safety async tutorial',
      levelLabel: 'Beginner',
      durationLabel: '20+ min',
      videoId: 'F6K32-p-fD8',
    ),
    VideoTutorialModel(
      id: 'python_automation_video',
      techId: 'python',
      technologyTitle: 'Python',
      title: 'Python for Automation',
      description:
          'YouTube tutorials focused on scripts, files, loops, APIs, and practical automation work.',
      youtubeQuery: 'Python automation tutorial projects for beginners',
      levelLabel: 'Beginner',
      durationLabel: '40+ min',
      videoId: '_uQrJ0TkZlc',
    ),
    VideoTutorialModel(
      id: 'react_hooks_video',
      techId: 'react',
      technologyTitle: 'React',
      title: 'React Components and Hooks',
      description:
          'Frontend-focused walkthroughs for JSX, components, props, state, hooks, and routing.',
      youtubeQuery: 'React hooks components routing tutorial project',
      levelLabel: 'Intermediate',
      durationLabel: '45+ min',
      videoId: 'bMknfKXIFA8',
    ),
    VideoTutorialModel(
      id: 'node_api_video',
      techId: 'node',
      technologyTitle: 'Node.js',
      title: 'Node.js REST API Build',
      description:
          'Backend tutorial searches for Express APIs, middleware, auth, and CRUD patterns.',
      youtubeQuery: 'Node.js Express REST API tutorial auth CRUD',
      levelLabel: 'Intermediate',
      durationLabel: '50+ min',
      videoId: 'ENrzD9fqZK4',
    ),
    VideoTutorialModel(
      id: 'sql_queries_video',
      techId: 'sql',
      technologyTitle: 'SQL',
      title: 'SQL Queries and Joins',
      description:
          'Database video lessons for select queries, joins, aggregations, and interview revision.',
      youtubeQuery: 'SQL tutorial joins group by database interview questions',
      levelLabel: 'Beginner',
      durationLabel: '25+ min',
      videoId: 'HXV3zeQKqGY',
    ),
    VideoTutorialModel(
      id: 'testing_practice_video',
      techId: 'testing',
      technologyTitle: 'Testing',
      title: 'Testing Fundamentals',
      description:
          'Guided videos on unit tests, widget tests, integration tests, and QA thinking.',
      youtubeQuery:
          'software testing fundamentals unit integration testing tutorial',
      levelLabel: 'Beginner',
      durationLabel: '35+ min',
      videoId: '7rZ_XvF0f3Y',
    ),
    VideoTutorialModel(
      id: 'devops_pipeline_video',
      techId: 'devops',
      technologyTitle: 'DevOps',
      title: 'DevOps CI/CD Pipeline Basics',
      description:
          'YouTube searches for Git workflow, CI/CD, Docker, deployment, and monitoring basics.',
      youtubeQuery: 'DevOps CI CD pipeline Docker deployment tutorial',
      levelLabel: 'Intermediate',
      durationLabel: '45+ min',
      videoId: 'hQcW0ubp_Yc',
    ),
    VideoTutorialModel(
      id: 'git_github_video',
      techId: 'git',
      technologyTitle: 'Git & GitHub',
      title: 'Git & GitHub Crash Course',
      description:
          'Learn how to use Git for version control and GitHub for collaboration.',
      youtubeQuery: 'Git and GitHub tutorial for beginners crash course',
      levelLabel: 'Beginner',
      durationLabel: '30+ min',
      videoId: 'RGOj5yH7evk',
    ),
    VideoTutorialModel(
      id: 'soft_skills_video',
      techId: 'softskills',
      technologyTitle: 'Soft Skills',
      title: 'Communication Skills for Tech',
      description:
          'Being successful in tech is not just about coding; it is about communication.',
      youtubeQuery:
          'Communication skills for developers and software engineers',
      levelLabel: 'Beginner',
      durationLabel: '15+ min',
      videoId: 'mP_S8Z9_c3o',
    ),
  ];
}
