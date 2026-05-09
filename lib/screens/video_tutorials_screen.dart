import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/video_tutorial_model.dart';
import '../widgets/results_background.dart';
import '../services/firestore_service.dart';
import 'video_player_screen.dart';

class VideoTutorialsScreen extends StatelessWidget {
  final List<VideoTutorialModel> tutorials;

  const VideoTutorialsScreen({super.key, required this.tutorials});

  void _openTutorial(
    BuildContext context,
    VideoTutorialModel tutorial,
  ) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => VideoPlayerScreen(
          videoId: tutorial.videoId,
          title: tutorial.title,
        ),
      ),
    );
  }

  Future<void> _copyTutorialLink(
    BuildContext context,
    VideoTutorialModel tutorial,
  ) async {
    await Clipboard.setData(
      ClipboardData(text: tutorial.youtubeSearchUri.toString()),
    );
    if (!context.mounted) {
      return;
    }

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Tutorial link copied to clipboard.')),
      );
  }

  Future<void> _saveTutorial(
    BuildContext context,
    VideoTutorialModel tutorial,
  ) async {
    try {
      final firestoreService = FirestoreService();
      await firestoreService.saveVideoToLibrary(tutorial.videoId, tutorial.title);
      
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("${tutorial.title} तुमच्या 'Saved' लिस्टमध्ये ॲड झाला आहे!"),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
        ),
      );
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("सेव्ह करताना अडचण आली: $e")),
      );
    }
  }

  void _downloadTutorial(BuildContext context, VideoTutorialModel tutorial) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF0D1B2A),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
          side: const BorderSide(color: Color(0xFF7AEAFF), width: 1),
        ),
        title: const Text("Download Lecture", style: TextStyle(color: Color(0xFF7AEAFF))),
        content: Text(
          "YouTube मधील '${tutorial.title}' व्हिडिओ थेट डाउनलोड करणे मर्यादित आहे. तुम्ही हे लेक्चर तुमच्या 'Library' मध्ये सेव्ह करू शकता.",
          style: const TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK", style: TextStyle(color: Color(0xFF7AEAFF))),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.paddingOf(context).top + kToolbarHeight + 12;

    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: const Text('YouTube Tutorials'),
      ),
      body: ResultsBackground(
        child: ListView(
          padding: EdgeInsets.fromLTRB(16, topInset, 16, 24),
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF6B1111), Color(0xFFB52E2E)],
                ),
                border: Border.all(color: const Color(0xFFFF9C9C)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(
                        Icons.ondemand_video_rounded,
                        color: Color(0xFFFFE0E0),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Video Learning Section',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                            fontSize: 17,
                            fontFamily: 'monospace',
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '${tutorials.length} tutorial searches ready. Open any card to continue learning on YouTube.',
                    style: const TextStyle(
                      color: Color(0xFFFFE3E3),
                      height: 1.35,
                      fontFamily: 'monospace',
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            if (tutorials.isEmpty)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: const Color(0xFF5C2A16).withValues(alpha: 0.84),
                  border: Border.all(color: const Color(0xFFFFB064)),
                ),
                child: const Text(
                  'No tutorials match the current filters yet.',
                  style: TextStyle(
                    color: Color(0xFFFFE3C5),
                    fontFamily: 'monospace',
                  ),
                ),
              )
            else
              ...tutorials.map(
                (tutorial) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _VideoTutorialCard(
                    tutorial: tutorial,
                    onOpen: () => _openTutorial(context, tutorial),
                    onCopy: () => _copyTutorialLink(context, tutorial),
                    onSave: () => _saveTutorial(context, tutorial),
                    onDownload: () => _downloadTutorial(context, tutorial),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _VideoTutorialCard extends StatelessWidget {
  final VideoTutorialModel tutorial;
  final VoidCallback onOpen;
  final VoidCallback onCopy;
  final VoidCallback onSave;
  final VoidCallback onDownload;

  const _VideoTutorialCard({
    required this.tutorial,
    required this.onOpen,
    required this.onCopy,
    required this.onSave,
    required this.onDownload,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF7A3819), Color(0xFF8F4C2A)],
        ),
        border: Border.all(color: const Color(0xFFFFC26B)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x401E0D05),
            blurRadius: 12,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: const Color(0xFF5A210D),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFFFC26B)),
                ),
                child: const Icon(
                  Icons.play_circle_fill_rounded,
                  color: Color(0xFFFFE2BE),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tutorial.title,
                      style: const TextStyle(
                        color: Color(0xFFFFF0DB),
                        fontWeight: FontWeight.w800,
                        fontSize: 16,
                        fontFamily: 'monospace',
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      tutorial.technologyTitle,
                      style: const TextStyle(
                        color: Color(0xFFFFC887),
                        fontWeight: FontWeight.w700,
                        fontFamily: 'monospace',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            tutorial.description,
            style: const TextStyle(
              color: Color(0xFFFFE6CA),
              height: 1.35,
              fontFamily: 'monospace',
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _TutorialChip(
                icon: Icons.bolt_rounded,
                label: tutorial.levelLabel,
              ),
              _TutorialChip(
                icon: Icons.schedule_rounded,
                label: tutorial.durationLabel,
              ),
              _TutorialChip(
                icon: Icons.search_rounded,
                label: 'YouTube search',
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                flex: 2,
                child: FilledButton.icon(
                  onPressed: onOpen,
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFFFFD49A),
                    foregroundColor: const Color(0xFF51210C),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  icon: const Icon(Icons.play_arrow_rounded),
                  label: const Text(
                    'Watch',
                    style: TextStyle(fontWeight: FontWeight.w800, fontFamily: 'monospace'),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              _SmallActionCircle(icon: Icons.bookmark_add_rounded, onTap: onSave, color: const Color(0xFFFFC26B)),
              const SizedBox(width: 8),
              _SmallActionCircle(icon: Icons.download_for_offline_rounded, onTap: onDownload, color: const Color(0xFFFFB768)),
              const SizedBox(width: 8),
              _SmallActionCircle(icon: Icons.copy_rounded, onTap: onCopy, color: const Color(0xFFFF9E6B)),
            ],
          ),
        ],
      ),
    );
  }
}

class _SmallActionCircle extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final Color color;

  const _SmallActionCircle({required this.icon, required this.onTap, required this.color});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(50),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: color.withValues(alpha: 0.5)),
          color: color.withValues(alpha: 0.1),
        ),
        child: Icon(icon, size: 20, color: color),
      ),
    );
  }
}

class _TutorialChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _TutorialChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF6D2D13).withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: const Color(0xFFFFB768)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: const Color(0xFFFFD29E)),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFFFFEDD8),
              fontWeight: FontWeight.w700,
              fontFamily: 'monospace',
            ),
          ),
        ],
      ),
    );
  }
}
