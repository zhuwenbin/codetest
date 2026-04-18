import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reading_app/core/theme/app_theme.dart';
import 'package:reading_app/presentation/providers/book_providers.dart';

class ReaderPage extends ConsumerStatefulWidget {
  final String bookId;
  final String? chapterId;

  const ReaderPage({
    super.key,
    required this.bookId,
    this.chapterId,
  });

  @override
  ConsumerState<ReaderPage> createState() => _ReaderPageState();
}

class _ReaderPageState extends ConsumerState<ReaderPage> {
  bool _showMenu = false;
  double _fontSize = 18.0;
  final double _lineHeight = 1.8;

  @override
  Widget build(BuildContext context) {
    final currentChapterId = widget.chapterId;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F0E6),
      body: GestureDetector(
        onTap: () {
          setState(() {
            _showMenu = !_showMenu;
          });
        },
        child: Stack(
          children: [
            _buildReaderContent(currentChapterId),
            if (_showMenu) _buildMenuOverlay(),
          ],
        ),
      ),
    );
  }

  Widget _buildReaderContent(String? chapterId) {
    if (chapterId == null) {
      return FutureBuilder(
        future: ref.watch(chaptersProvider(widget.bookId).future),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('加载失败: ${snapshot.error}'));
          }
          return const Center(child: Text('暂无章节'));
        },
      );
    }

    final chapterAsync = ref.watch(chapterContentProvider(chapterId));

    return chapterAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stackTrace) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('加载失败: $error'),
            TextButton(
              onPressed: () => ref.refresh(chapterContentProvider(chapterId)),
              child: const Text('重试'),
            ),
          ],
        ),
      ),
      data: (chapter) {
        return SafeArea(
          child: Column(
            children: [
              if (_showMenu)
                AppBar(
                  backgroundColor: AppTheme.primaryColor,
                  foregroundColor: Colors.white,
                  title: Text(chapter.title),
                  leading: IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Text(
                          chapter.title,
                          style: TextStyle(
                            fontSize: _fontSize + 4,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        chapter.content,
                        style: TextStyle(
                          fontSize: _fontSize,
                          height: _lineHeight,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 32),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TextButton.icon(
                            onPressed: _goToPrevChapter,
                            icon: const Icon(Icons.chevron_left),
                            label: const Text('上一章'),
                          ),
                          TextButton.icon(
                            onPressed: _goToNextChapter,
                            icon: const Icon(Icons.chevron_right),
                            label: const Text('下一章'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMenuOverlay() {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildFontSizeSettings(),
            const SizedBox(height: 16),
            _buildQuickActions(),
          ],
        ),
      ),
    );
  }

  Widget _buildFontSizeSettings() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '字体大小',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.remove),
              onPressed: () {
                setState(() {
                  if (_fontSize > 12) _fontSize--;
                });
              },
            ),
            Expanded(
              child: Slider(
                value: _fontSize,
                min: 12,
                max: 28,
                divisions: 16,
                label: '${_fontSize.toInt()}',
                onChanged: (value) {
                  setState(() {
                    _fontSize = value;
                  });
                },
              ),
            ),
            IconButton(
              icon: const Icon(Icons.add),
              onPressed: () {
                setState(() {
                  if (_fontSize < 28) _fontSize++;
                });
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildQuickActions() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildActionItem(Icons.menu_book, '目录', () {}),
        _buildActionItem(Icons.brightness_medium, '亮度', () {}),
        _buildActionItem(Icons.palette, '主题', () {}),
        _buildActionItem(Icons.settings, '设置', () {}),
      ],
    );
  }

  Widget _buildActionItem(IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Icon(icon, size: 28),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }

  void _goToPrevChapter() {
    // TODO: 实现上一章逻辑
  }

  void _goToNextChapter() {
    // TODO: 实现下一章逻辑
  }
}
