import 'package:flutter/services.dart';
import 'package:flutter/material.dart';

import '../models/tech_model.dart';
import '../services/pdf_service.dart';
import '../widgets/knowledge_background.dart';

class DetailScreen extends StatefulWidget {
  final TechModel tech;
  final String title;
  final String description;
  final List<TechPageModel> pages;
  final bool isFavorite;
  final bool isCompleted;
  final VoidCallback onToggleFavorite;
  final VoidCallback onToggleComplete;
  final String addToFavoritesLabel;
  final String removeFromFavoritesLabel;

  const DetailScreen({
    super.key,
    required this.tech,
    required this.title,
    required this.description,
    required this.pages,
    required this.isFavorite,
    required this.isCompleted,
    required this.onToggleFavorite,
    required this.onToggleComplete,
    required this.addToFavoritesLabel,
    required this.removeFromFavoritesLabel,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late final PageController _pageController;
  late bool _isFavorite;
  late bool _isCompleted;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _isFavorite = widget.isFavorite;
    _isCompleted = widget.isCompleted;
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _toggleFavorite() {
    widget.onToggleFavorite();
    setState(() {
      _isFavorite = !_isFavorite;
    });
  }

  void _toggleComplete() {
    widget.onToggleComplete();
    setState(() {
      _isCompleted = !_isCompleted;
    });
  }

  void _goToPage(int page) {
    _pageController.animateToPage(
      page,
      duration: const Duration(milliseconds: 240),
      curve: Curves.easeInOut,
    );
  }

  Future<void> _copyCode(String code) async {
    await Clipboard.setData(ClipboardData(text: code));
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Code copied to clipboard.')),
      );
  }

  @override
  Widget build(BuildContext context) {
    final progress = widget.pages.isEmpty
        ? 0.0
        : (_currentPage + 1) / widget.pages.length;
    final topInset = MediaQuery.paddingOf(context).top + kToolbarHeight + 10;

    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () => PdfService.generateAndPrintTechPdf(widget.tech),
            icon: const Icon(
              Icons.picture_as_pdf_rounded,
              color: Color(0xFF7AEAFF),
            ),
            tooltip: 'Download PDF',
          ),
          IconButton(
            onPressed: _toggleFavorite,
            icon: Icon(
              _isFavorite ? Icons.star_rounded : Icons.star_border_rounded,
              color: const Color(0xFFFFD451),
            ),
            tooltip: _isFavorite
                ? widget.removeFromFavoritesLabel
                : widget.addToFavoritesLabel,
          ),
        ],
      ),
      body: KnowledgeBackground(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(16, topInset, 16, 10),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF0D2748), Color(0xFF1A4A76)],
                  ),
                  border: Border.all(color: const Color(0xFF46D9FF)),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x4D00B7FF),
                      blurRadius: 18,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.description,
                      style: const TextStyle(
                        color: Color(0xFFE2F5FF),
                        fontWeight: FontWeight.w600,
                        height: 1.3,
                        fontFamily: 'monospace',
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _InfoPill(
                          icon: Icons.category_rounded,
                          label: widget.tech.categoryLabel,
                        ),
                        _InfoPill(
                          icon: Icons.menu_book_rounded,
                          label: '${widget.tech.lessonCount} lessons',
                        ),
                        _InfoPill(
                          icon: Icons.schedule_rounded,
                          label: '${widget.tech.estimatedMinutes} min',
                        ),
                        _InfoPill(
                          icon: Icons.bolt_rounded,
                          label: widget.tech.difficultyLabel,
                        ),
                        if (_isCompleted)
                          _InfoPill(
                            icon: Icons.check_circle_rounded,
                            label: 'Completed',
                            color: const Color(0xFF6AF2B7),
                          ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: _toggleFavorite,
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFF7AEAFF),
                        foregroundColor: const Color(0xFF012137),
                      ),
                      icon: Icon(
                        _isFavorite
                            ? Icons.star_rounded
                            : Icons.star_border_rounded,
                      ),
                      label: Text(
                        _isFavorite
                            ? widget.removeFromFavoritesLabel
                            : widget.addToFavoritesLabel,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (widget.pages.isNotEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(99),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 6,
                        backgroundColor: const Color(0xFF224369),
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          Color(0xFF63E9FF),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Text(
                          'Page ${_currentPage + 1} / ${widget.pages.length}',
                          style: const TextStyle(
                            color: Color(0xFFD3EEFF),
                            fontWeight: FontWeight.w700,
                            fontFamily: 'monospace',
                          ),
                        ),
                        const Spacer(),
                        IconButton(
                          onPressed: _currentPage == 0
                              ? null
                              : () => _goToPage(_currentPage - 1),
                          icon: const Icon(Icons.chevron_left_rounded),
                          color: const Color(0xFF87EAFF),
                        ),
                        IconButton(
                          onPressed: _currentPage == widget.pages.length - 1
                              ? null
                              : () => _goToPage(_currentPage + 1),
                          icon: const Icon(Icons.chevron_right_rounded),
                          color: const Color(0xFF87EAFF),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Wrap(
                      spacing: 6,
                      children: List.generate(widget.pages.length, (index) {
                        final selected = index == _currentPage;
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 220),
                          width: selected ? 18 : 7,
                          height: 7,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(99),
                            color: selected
                                ? const Color(0xFF66E9FF)
                                : const Color(0xFF33597E),
                          ),
                        );
                      }),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 8),
            Expanded(
              child: widget.pages.isEmpty
                  ? const Center(
                      child: Text(
                        'No pages available.',
                        style: TextStyle(color: Color(0xFFE5F7FF)),
                      ),
                    )
                  : PageView.builder(
                      controller: _pageController,
                      itemCount: widget.pages.length,
                      onPageChanged: (page) {
                        setState(() {
                          _currentPage = page;
                        });
                      },
                      itemBuilder: (context, index) {
                        final page = widget.pages[index];
                        return SingleChildScrollView(
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(18),
                              gradient: const LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [Color(0xFF0E2747), Color(0xFF173B64)],
                              ),
                              border: Border.all(color: const Color(0xFF3076B3)),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x5200A8FF),
                                  blurRadius: 14,
                                  offset: Offset(0, 10),
                                ),
                              ],
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    page.title,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 19,
                                      fontWeight: FontWeight.w800,
                                      fontFamily: 'monospace',
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    page.summary,
                                    style: const TextStyle(
                                      color: Color(0xFFD7EEFF),
                                      fontSize: 15,
                                      height: 1.35,
                                      fontFamily: 'monospace',
                                    ),
                                  ),
                                  const SizedBox(height: 13),
                                  ...page.points.map(
                                    (point) => Padding(
                                      padding: const EdgeInsets.only(bottom: 9),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const Padding(
                                            padding: EdgeInsets.only(
                                              top: 7,
                                              right: 8,
                                            ),
                                            child: Icon(
                                              Icons.fiber_manual_record_rounded,
                                              size: 7,
                                              color: Color(0xFF66E9FF),
                                            ),
                                          ),
                                          Expanded(
                                            child: Text(
                                              point,
                                              style: const TextStyle(
                                                color: Color(0xFFEAF7FF),
                                                height: 1.3,
                                                fontFamily: 'monospace',
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  if (page.codeExample != null) ...[
                                    const SizedBox(height: 6),
                                    Container(
                                      width: double.infinity,
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: const Color(
                                          0xFF071B30,
                                        ).withValues(alpha: 0.95),
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          color: const Color(0xFF2A628E),
                                        ),
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              const Text(
                                                'Code Example',
                                                style: TextStyle(
                                                  color: Color(0xFF86EFFF),
                                                  fontWeight: FontWeight.w700,
                                                  fontFamily: 'monospace',
                                                ),
                                              ),
                                              const Spacer(),
                                              IconButton(
                                                onPressed: () => _copyCode(
                                                  page.codeExample!,
                                                ),
                                                icon: const Icon(
                                                  Icons.copy_rounded,
                                                  color: Color(0xFF86EFFF),
                                                ),
                                                tooltip: 'Copy code',
                                              ),
                                            ],
                                          ),
                                          SelectableText(
                                            page.codeExample!,
                                            style: const TextStyle(
                                              color: Color(0xFFBAF7FF),
                                              fontFamily: 'monospace',
                                              fontSize: 13,
                                              height: 1.4,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                  if (index == widget.pages.length - 1) ...[
                                    const SizedBox(height: 18),
                                    SizedBox(
                                      width: double.infinity,
                                      child: FilledButton.icon(
                                        onPressed: _toggleComplete,
                                        style: FilledButton.styleFrom(
                                          backgroundColor: const Color(0xFF6AF2B7)
                                              .withValues(alpha: 0.9),
                                          foregroundColor:
                                              const Color(0xFF072417),
                                        ),
                                        icon: Icon(_isCompleted
                                            ? Icons.check_circle_rounded
                                            : Icons.task_alt_rounded),
                                        label: Text(_isCompleted
                                            ? 'Topic Finished!'
                                            : 'Mark as Fully Read'),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoPill extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color? color;

  const _InfoPill({required this.icon, required this.label, this.color});

  @override
  Widget build(BuildContext context) {
    final themeColor = color ?? const Color(0xFF7AEAFF);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: themeColor.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: themeColor.withValues(alpha: 0.5)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: themeColor),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              color: themeColor,
              fontWeight: FontWeight.w700,
              fontFamily: 'monospace',
            ),
          ),
        ],
      ),
    );
  }
}
