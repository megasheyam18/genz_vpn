import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/add_bookmark_dialog_widget.dart';
import './widgets/context_menu_widget.dart';
import './widgets/empty_state_widget.dart';
import './widgets/saved_page_card_widget.dart';
import './widgets/search_bar_widget.dart';

class SavedPagesScreen extends StatefulWidget {
  const SavedPagesScreen({Key? key}) : super(key: key);

  @override
  State<SavedPagesScreen> createState() => _SavedPagesScreenState();
}

class _SavedPagesScreenState extends State<SavedPagesScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Map<String, dynamic>> _savedPages = [];
  List<Map<String, dynamic>> _filteredPages = [];
  Map<String, dynamic>? _selectedPage;
  bool _showContextMenu = false;

  @override
  void initState() {
    super.initState();
    _loadMockData();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _loadMockData() {
    _savedPages = [
      {
        "id": 1,
        "title":
            "Flutter Documentation - Getting Started with Flutter Development",
        "url": "https://docs.flutter.dev/get-started",
        "favicon":
            "https://docs.flutter.dev/assets/images/shared/brand/flutter/logo/flutter-lockup.png",
        "saveDate": DateTime.now().subtract(const Duration(hours: 2)),
      },
      {
        "id": 2,
        "title": "GitHub - The world's leading software development platform",
        "url": "https://github.com",
        "favicon": "https://github.githubassets.com/favicons/favicon.svg",
        "saveDate": DateTime.now().subtract(const Duration(days: 1)),
      },
      {
        "id": 3,
        "title":
            "Stack Overflow - Where Developers Learn, Share, & Build Careers",
        "url": "https://stackoverflow.com",
        "favicon":
            "https://cdn.sstatic.net/Sites/stackoverflow/Img/apple-touch-icon.png",
        "saveDate": DateTime.now().subtract(const Duration(days: 2)),
      },
      {
        "id": 4,
        "title": "Medium - Where good ideas find you",
        "url": "https://medium.com",
        "favicon":
            "https://miro.medium.com/v2/resize:fill:152:152/1*sHhtYhaCe2Uc3IU0IgKwIQ.png",
        "saveDate": DateTime.now().subtract(const Duration(days: 3)),
      },
      {
        "id": 5,
        "title": "Dart Programming Language",
        "url": "https://dart.dev",
        "favicon": "https://dart.dev/assets/img/shared/dart/icon/64.png",
        "saveDate": DateTime.now().subtract(const Duration(days: 5)),
      },
      {
        "id": 6,
        "title": "Firebase - Google's Mobile Platform",
        "url": "https://firebase.google.com",
        "favicon":
            "https://firebase.google.com/images/brand-guidelines/logo-logomark.png",
        "saveDate": DateTime.now().subtract(const Duration(days: 7)),
      },
    ];
    _filteredPages = List.from(_savedPages);
  }

  void _filterPages(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredPages = List.from(_savedPages);
      } else {
        _filteredPages =
            _savedPages.where((page) {
              final title = (page['title'] as String).toLowerCase();
              final url = (page['url'] as String).toLowerCase();
              final searchQuery = query.toLowerCase();
              return title.contains(searchQuery) || url.contains(searchQuery);
            }).toList();
      }
    });
  }

  void _clearSearch() {
    _searchController.clear();
    _filterPages('');
  }

  void _showContextMenuForPage(Map<String, dynamic> page) {
    setState(() {
      _selectedPage = page;
      _showContextMenu = true;
    });
  }

  void _hideContextMenu() {
    setState(() {
      _showContextMenu = false;
      _selectedPage = null;
    });
  }

  void _openPage(Map<String, dynamic> page) {
    _hideContextMenu();
    Navigator.pushNamed(context, '/browser-screen');
    _showToast('Opening ${page['title']}');
  }

  void _openPageInNewTab(Map<String, dynamic> page) {
    _hideContextMenu();
    Navigator.pushNamed(context, '/browser-screen');
    _showToast('Opening ${page['title']} in new tab');
  }

  void _editPage(Map<String, dynamic> page) {
    _hideContextMenu();
    _showAddBookmarkDialog(
      initialTitle: page['title'] as String,
      initialUrl: page['url'] as String,
      isEdit: true,
      pageId: page['id'] as int,
    );
  }

  void _sharePage(Map<String, dynamic> page) {
    _hideContextMenu();
    _showToast('Sharing ${page['title']}');
  }

  void _deletePage(Map<String, dynamic> page) {
    setState(() {
      _savedPages.removeWhere((p) => p['id'] == page['id']);
      _filterPages(_searchController.text);
    });
    _hideContextMenu();
    _showToast('Page deleted');
  }

  void _showAddBookmarkDialog({
    String? initialTitle,
    String? initialUrl,
    bool isEdit = false,
    int? pageId,
  }) {
    showDialog(
      context: context,
      builder:
          (context) => AddBookmarkDialogWidget(
            onAdd: (title, url) {
              if (isEdit && pageId != null) {
                _updateBookmark(pageId, title, url);
              } else {
                _addBookmark(title, url);
              }
            },
          ),
    );
  }

  void _addBookmark(String title, String url) {
    final newBookmark = {
      "id": _savedPages.length + 1,
      "title": title,
      "url": url,
      "favicon": _generateFaviconUrl(url),
      "saveDate": DateTime.now(),
    };

    setState(() {
      _savedPages.insert(0, newBookmark);
      _filterPages(_searchController.text);
    });

    _showToast('Bookmark added');
  }

  void _updateBookmark(int pageId, String title, String url) {
    setState(() {
      final index = _savedPages.indexWhere((page) => page['id'] == pageId);
      if (index != -1) {
        _savedPages[index] = {
          ..._savedPages[index],
          'title': title,
          'url': url,
          'favicon': _generateFaviconUrl(url),
        };
        _filterPages(_searchController.text);
      }
    });

    _showToast('Bookmark updated');
  }

  String _generateFaviconUrl(String url) {
    try {
      final uri = Uri.parse(url);
      return 'https://${uri.host}/favicon.ico';
    } catch (e) {
      return '';
    }
  }

  void _navigateToBrowser() {
    Navigator.pushNamed(context, '/browser-screen');
  }

  void _showToast(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppTheme.surfaceAccent,
      textColor: AppTheme.textPrimary,
      fontSize: 14.sp,
    );
  }

  Future<void> _refreshPages() async {
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      _loadMockData();
    });
    _showToast('Pages refreshed');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primaryBackgroundDark,
      appBar: AppBar(
        backgroundColor: AppTheme.primaryBackgroundDark,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Padding(
            padding: EdgeInsets.all(3.w),
            child: CustomIconWidget(
              iconName: 'arrow_back',
              color: AppTheme.textPrimary,
              size: 6.w,
            ),
          ),
        ),
        title: Text(
          'Saved Pages',
          style: AppTheme.darkTheme.textTheme.titleLarge?.copyWith(
            color: AppTheme.textPrimary,
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          GestureDetector(
            onTap: () => _showAddBookmarkDialog(),
            child: Padding(
              padding: EdgeInsets.all(3.w),
              child: CustomIconWidget(
                iconName: 'bookmark_add',
                color: AppTheme.accentPrimary,
                size: 6.w,
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                // Search bar
                SearchBarWidget(
                  controller: _searchController,
                  onChanged: _filterPages,
                  onClear: _clearSearch,
                ),

                // Content
                Expanded(
                  child:
                      _filteredPages.isEmpty
                          ? _searchController.text.isNotEmpty
                              ? _buildNoResultsWidget()
                              : EmptyStateWidget(
                                onBrowseNow: _navigateToBrowser,
                              )
                          : RefreshIndicator(
                            onRefresh: _refreshPages,
                            color: AppTheme.accentPrimary,
                            backgroundColor: AppTheme.secondaryBackgroundDark,
                            child: GridView.builder(
                              padding: EdgeInsets.symmetric(
                                horizontal: 4.w,
                                vertical: 2.h,
                              ),
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    crossAxisSpacing: 3.w,
                                    mainAxisSpacing: 3.w,
                                    childAspectRatio: 0.8,
                                  ),
                              itemCount: _filteredPages.length,
                              itemBuilder: (context, index) {
                                final page = _filteredPages[index];
                                return SavedPageCardWidget(
                                  pageData: page,
                                  onTap: () => _openPage(page),
                                  onLongPress:
                                      () => _showContextMenuForPage(page),
                                  onDelete: () => _deletePage(page),
                                );
                              },
                            ),
                          ),
                ),
              ],
            ),

            // Context menu overlay
            if (_showContextMenu && _selectedPage != null)
              ContextMenuWidget(
                pageData: _selectedPage!,
                onOpen: () => _openPage(_selectedPage!),
                onOpenNewTab: () => _openPageInNewTab(_selectedPage!),
                onEdit: () => _editPage(_selectedPage!),
                onShare: () => _sharePage(_selectedPage!),
                onDelete: () => _deletePage(_selectedPage!),
                onDismiss: _hideContextMenu,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildNoResultsWidget() {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 8.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomIconWidget(
              iconName: 'search_off',
              color: AppTheme.textSecondary,
              size: 15.w,
            ),
            SizedBox(height: 2.h),
            Text(
              'No Results Found',
              style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
                color: AppTheme.textPrimary,
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 1.h),
            Text(
              'Try searching with different keywords',
              style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.textSecondary,
                fontSize: 12.sp,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
