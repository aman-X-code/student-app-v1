// lib/presentation/screens/multimedia/multimedia_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/models/chat_model.dart';
import '../../../core/providers/multimedia_provider.dart';
import '../../widgets/chat_list_item.dart';
import 'chat_detail_screen.dart';

class MultimediaScreen extends ConsumerStatefulWidget {
  const MultimediaScreen({super.key});

  @override
  ConsumerState<MultimediaScreen> createState() => _MultimediaScreenState();
}

class _MultimediaScreenState extends ConsumerState<MultimediaScreen> {
  final TextEditingController _searchController = TextEditingController();
  bool _isSearching = false;
  String _selectedCategory = 'All';

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _toggleSearch() {
    setState(() {
      _isSearching = !_isSearching;
      if (!_isSearching) {
        _searchController.clear();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final allChats = ref.watch(multimediaProvider);
    final tabNames = ['All', 'Class', 'School', 'Unread'];

    final List<Chat> filteredData;
    switch (_selectedCategory) {
      case 'Class':
        filteredData = allChats
            .where((c) => c.chatType == 'class' || c.chatType == 'subject')
            .toList();
        break;
      case 'School':
        filteredData = allChats.where((c) => c.chatType == 'school').toList();
        break;
      case 'Unread':
        filteredData = allChats.where((c) => c.unreadCount > 0).toList();
        break;
      case 'All':
      default:
        filteredData = allChats;
        break;
    }

    final searchQuery = _searchController.text.toLowerCase();
    final searchResults = filteredData.where((chat) {
      return chat.groupName.toLowerCase().contains(searchQuery) ||
          chat.lastMessage.toLowerCase().contains(searchQuery) ||
          chat.sender.toLowerCase().contains(searchQuery);
    }).toList();

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor:
            theme.appBarTheme.backgroundColor ?? theme.colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: _isSearching
            ? TextField(
                controller: _searchController,
                autofocus: true,
                decoration: const InputDecoration(
                  hintText: 'Search chats...',
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.zero,
                ),
                style: const TextStyle(fontSize: 18),
              )
            : const Text('Multimedia'),
        actions: [
          IconButton(
            icon: Icon(_isSearching ? Icons.close : Icons.search),
            onPressed: _toggleSearch,
            tooltip: _isSearching ? 'Close search' : 'Search',
          ),
        ],
      ),
      body: Column(
        children: [
          if (!_isSearching)
            Container(
              height: 50,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              alignment: Alignment.centerLeft,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(tabNames.length, (index) {
                    final isSelected = _selectedCategory == tabNames[index];
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedCategory = tabNames[index];
                        });
                      },
                      child: Container(
                        margin: const EdgeInsets.only(right: 12),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? theme.colorScheme.primary
                              : theme.colorScheme.surface,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: isSelected
                                ? theme.colorScheme.primary
                                : theme.colorScheme.outline
                                    .withValues(alpha: 0.3),
                          ),
                        ),
                        child: Text(
                          tabNames[index],
                          style: TextStyle(
                            color: isSelected
                                ? theme.colorScheme.onPrimary
                                : theme.colorScheme.onSurface,
                            fontWeight: isSelected
                                ? FontWeight.w600
                                : FontWeight.normal,
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ),
          Expanded(
            child: searchResults.isEmpty
                ? Center(
                    child: Text(
                      _searchController.text.isEmpty
                          ? 'No messages in this category'
                          : 'No results found',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color:
                            theme.colorScheme.onSurface.withValues(alpha: 0.6),
                      ),
                    ),
                  )
                : ListView.builder(
                    key: ValueKey(_selectedCategory),
                    physics: const ClampingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemCount: searchResults.length,
                    // Performance optimizations for smooth scrolling
                    itemExtent:
                        80.0, // Approximate height for better performance
                    cacheExtent: 400.0, // Cache more items for smooth scrolling
                    addAutomaticKeepAlives: false, // Better memory management
                    addRepaintBoundaries:
                        false, // We'll add them manually where needed
                    itemBuilder: (context, itemIndex) {
                      final chat = searchResults[itemIndex];
                      return RepaintBoundary(
                        child: ChatListItem(
                          groupName: chat.groupName,
                          lastMessage: chat.lastMessage,
                          sender: chat.sender,
                          time: chat.time,
                          unreadCount: chat.unreadCount,
                          isGroup: chat.isGroup,
                          avatarUrl: chat.avatarUrl,
                          chatType: chat.chatType,
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) => ChatDetailScreen(
                                  groupName: chat.groupName,
                                  avatarUrl: chat.avatarUrl,
                                  chatType: chat.chatType,
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
