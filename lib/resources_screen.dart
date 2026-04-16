import 'package:flutter/material.dart';
import 'package:quiz/data/resources_data.dart';
import 'package:quiz/services/mongodb_service.dart';

class ResourcesScreen extends StatefulWidget {
  const ResourcesScreen({required this.isDark, super.key});

  final bool isDark;

  @override
  State<ResourcesScreen> createState() => _ResourcesScreenState();
}

class _ResourcesScreenState extends State<ResourcesScreen> {
  List<Map<String, dynamic>> _resources = [];
  bool _isLoading = true;
  String? _error;

  Color get _card => widget.isDark ? const Color(0xFF1F2937) : Colors.white;
  Color get _border => widget.isDark ? const Color(0xFF374151) : const Color(0xFFE5E7EB);
  Color get _title => widget.isDark ? const Color(0xFFF9FAFB) : const Color(0xFF111827);
  Color get _sub => widget.isDark ? const Color(0xFF9CA3AF) : const Color(0xFF6B7280);

  @override
  void initState() {
    super.initState();
    _fetchResources();
  }

  Future<void> _fetchResources() async {
    try {
      final data = await MongoService.getResources();
      if (mounted) {
        setState(() {
          // If MongoDB is empty, fallback to local data for now
          _resources = data.isNotEmpty ? data : ResourceData.vastResources;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _resources = ResourceData.vastResources; // Fallback
          _error = e.toString();
          _isLoading = false;
        });
      }
    }
  }

  void _viewResource(String title, String content) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Resource Detail',
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (ctx, anim1, anim2) => Center(
        child: Container(
          width: MediaQuery.of(ctx).size.width * 0.8,
          height: MediaQuery.of(ctx).size.height * 0.85,
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
          decoration: BoxDecoration(
            color: widget.isDark ? const Color(0xFF1F2937) : Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [BoxShadow(color: Colors.black.withAlpha(51), blurRadius: 40)],
          ),
          child: Column(
            children: [
              // Header
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(color: _border)),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(title,
                          style: TextStyle(
                              color: _title,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              decoration: TextDecoration.none,
                              fontFamily: 'Outfit')),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(ctx),
                      icon: const Icon(Icons.close),
                      color: _sub,
                    ),
                  ],
                ),
              ),
              // Content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(32),
                  child: Material( // To allow selectable text or normal text feel
                    color: Colors.transparent,
                    child: Text(
                      content,
                      style: TextStyle(
                        color: widget.isDark ? Colors.white70 : const Color(0xFF374151),
                        fontSize: 16,
                        height: 1.8,
                        fontFamily: 'monospace',
                      ),
                    ),
                  ),
                ),
              ),
              // Bottom
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  border: Border(top: BorderSide(color: _border)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Starting Background Download...'), behavior: SnackBarBehavior.floating),
                        );
                      },
                      icon: const Icon(Icons.download, size: 16),
                      label: const Text('Save PDF Offline'),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton(
                      onPressed: () => Navigator.pop(ctx),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1D4ED8),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      child: const Text('Close'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      transitionBuilder: (ctx, anim1, anim2, child) {
        return FadeTransition(opacity: anim1, child: ScaleTransition(scale: anim1, child: child));
      },
    );
  }

  IconData _getIconData(int codePoint) {
    switch (codePoint) {
      case 0xe05e:
        return Icons.assignment;
      case 0xef41:
        return Icons.account_balance;
      case 0xe56f:
        return Icons.train;
      case 0xe433:
        return Icons.collections_bookmark;
      case 0xe0b0:
        return Icons.menu_book_rounded;
      default:
        return Icons.help_outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.all(36),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFF16A34A).withAlpha(20),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.menu_book_rounded, color: Color(0xFF16A34A), size: 28),
                ),
                const SizedBox(width: 18),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Sarkari Selection Vault',
                          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: _title, letterSpacing: -0.8)),
                      const SizedBox(height: 4),
                      Text('Complete, vast & free resources for SSC, Railway & Banking.',
                          style: TextStyle(fontSize: 15, color: _sub)),
                    ],
                  ),
                ),
                if (_error != null)
                  IconButton(
                    onPressed: _fetchResources,
                    icon: const Icon(Icons.refresh, color: Colors.orange),
                    tooltip: 'Local fallback active. Click to retry sync.',
                  ),
              ],
            ),
            const SizedBox(height: 40),

            ..._resources.map((cat) {
              final icon = _getIconData(cat['icon'] as int? ?? 0xe0b0);
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(icon, size: 20, color: const Color(0xFF1D4ED8)),
                      const SizedBox(width: 10),
                      Text(cat['category'] as String,
                          style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: _title)),
                    ],
                  ),
                  const SizedBox(height: 18),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 2.2,
                    ),
                    itemCount: (cat['items'] as List).length,
                    itemBuilder: (ctx, index) {
                      final item = (cat['items'] as List)[index];
                      return InkWell(
                        onTap: () => _viewResource(item['title'] as String, item['content'] as String),
                        borderRadius: BorderRadius.circular(16),
                        child: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: _card,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: _border),
                            boxShadow: [BoxShadow(color: Colors.black.withAlpha(widget.isDark ? 0 : 4), blurRadius: 10, offset: const Offset(0, 4))],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF1D4ED8).withAlpha(15),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Text(item['type'] as String,
                                        style: const TextStyle(color: Color(0xFF1D4ED8), fontSize: 9, fontWeight: FontWeight.bold)),
                                  ),
                                  const Icon(Icons.open_in_new, size: 14, color: Color(0xFF9CA3AF)),
                                ],
                              ),
                              const Spacer(),
                              Text(item['title'] as String,
                                  style: TextStyle(color: _title, fontWeight: FontWeight.bold, fontSize: 14),
                                  maxLines: 1, overflow: TextOverflow.ellipsis),
                              const SizedBox(height: 4),
                              Text(item['subtitle'] as String,
                                  style: TextStyle(color: _sub, fontSize: 11),
                                  maxLines: 1, overflow: TextOverflow.ellipsis),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 32),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }
}
