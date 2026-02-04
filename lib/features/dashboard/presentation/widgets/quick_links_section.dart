import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../../models/quick_link_model.dart';
import '../../state/quick_links_provider.dart';

class QuickLinksSection extends ConsumerWidget {
  const QuickLinksSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final quickLinksAsync = ref.watch(quickLinksNotifierProvider);

    return quickLinksAsync.when(
      data: (links) => Column(
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Quick Links',
                  style: GoogleFonts.outfit(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textDark,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      builder: (c) => _QuickLinksCustomizationSheet(
                        currentLinks: links,
                        onSave: (newLinks) {
                          ref
                              .read(quickLinksNotifierProvider.notifier)
                              .updateLinks(newLinks);
                          Navigator.pop(context);
                        },
                      ),
                    );
                  },
                  child: Row(
                    children: [
                      const Icon(
                        Icons.tune,
                        size: 16,
                        color: AppColors.textGrey,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Customize',
                        style: GoogleFonts.outfit(
                          fontSize: 14,
                          color: AppColors.textGrey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Links Grid
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: links.take(4).map((link) {
                // Display max 4
                return Expanded(child: _DashboardLinkItem(link: link));
              }).toList(),
            ),
          ),
        ],
      ),
      loading: () => const SizedBox(height: 100),
      error: (e, s) => const SizedBox(),
    );
  }
}

class _DashboardLinkItem extends StatelessWidget {
  final QuickLinkItemModel link;
  const _DashboardLinkItem({required this.link});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: AppColors.primaryTeal,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryTeal.withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Icon(link.icon, color: Colors.white, size: 28),
        ),
        const SizedBox(height: 8),
        Text(
          link.label,
          textAlign: TextAlign.center,
          style: GoogleFonts.outfit(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: AppColors.textDark,
            height: 1.2,
          ),
        ),
      ],
    );
  }
}

// -----------------------------------------------------------------------------
// CUSTOMIZATION SHEET
// -----------------------------------------------------------------------------

class _QuickLinksCustomizationSheet extends StatefulWidget {
  final List<QuickLinkItemModel> currentLinks;
  final Function(List<QuickLinkItemModel>) onSave;

  const _QuickLinksCustomizationSheet({
    required this.currentLinks,
    required this.onSave,
  });

  @override
  State<_QuickLinksCustomizationSheet> createState() =>
      _QuickLinksCustomizationSheetState();
}

class _QuickLinksCustomizationSheetState
    extends State<_QuickLinksCustomizationSheet> {
  late List<QuickLinkItemModel> selectedLinks;
  late List<QuickLinkItemModel> availableLinks;

  @override
  void initState() {
    super.initState();
    selectedLinks = List.from(widget.currentLinks);

    // Calculate available (All - Selected)
    final all = QuickLinksData.allLinks;
    availableLinks = all
        .where((l) => !selectedLinks.any((s) => s.id == l.id))
        .toList();
  }

  void _addLink(QuickLinkItemModel link) {
    if (selectedLinks.length >= 4) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Maximum 4 quick links allowed'),
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }
    setState(() {
      availableLinks.removeWhere((l) => l.id == link.id);
      selectedLinks.add(link);
    });
  }

  void _removeLink(QuickLinkItemModel link) {
    setState(() {
      selectedLinks.removeWhere((l) => l.id == link.id);
      availableLinks.add(link);
    });
  }

  void _reset() {
    setState(() {
      final defaults = QuickLinksData.defaultIds
          .map((id) => QuickLinksData.allLinks.firstWhere((e) => e.id == id))
          .toList();

      selectedLinks = defaults;
      availableLinks = QuickLinksData.allLinks
          .where((l) => !selectedLinks.any((s) => s.id == l.id))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.65, // slightly compact
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: Column(
        children: [
          // Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: const BoxDecoration(
              color: AppColors.primaryTeal,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(24),
                topRight: Radius.circular(24),
              ),
            ),
            child: Text(
              'Select Your Quick Links',
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          // Label for Selected Section
          Container(
            width: double.infinity,
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: Text(
              'Active Quick Links',
              style: GoogleFonts.outfit(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.textGrey,
              ),
            ),
          ),

          // Top Section: Selected Links (White Background)
          Expanded(
            flex: 2,
            child: Container(
              color: Colors.white,
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              child: ReorderableListView(
                scrollDirection: Axis.horizontal,
                onReorder: (oldIndex, newIndex) {
                  setState(() {
                    if (oldIndex < newIndex) {
                      newIndex -= 1;
                    }
                    final item = selectedLinks.removeAt(oldIndex);
                    selectedLinks.insert(newIndex, item);
                  });
                },
                children: [
                  for (int i = 0; i < selectedLinks.length; i++)
                    SizedBox(
                      key: ValueKey(selectedLinks[i].id),
                      width: (MediaQuery.of(context).size.width - 40) / 4,
                      child: Center(
                        child: _SheetLinkItem(
                          link: selectedLinks[i],
                          isAdded: true,
                          onTap: () => _removeLink(selectedLinks[i]),
                        ),
                      ),
                    ),

                  // Placeholder "Add" item if space permits (Visual only, functional logic purely through available list)
                  if (selectedLinks.length < 4)
                    SizedBox(
                      key: const ValueKey('add_placeholder'),
                      width: (MediaQuery.of(context).size.width - 40) / 4,
                      child: const Center(child: _AddPlaceholderItem()),
                    ),
                ],
              ),
            ),
          ),

          // Label for Available Section
          Container(
            width: double.infinity,
            color: Colors.grey.shade200,
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: Text(
              'Available Quick Links',
              style: GoogleFonts.outfit(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.textGrey,
              ),
            ),
          ),

          // Bottom Section: Available Links (Grey Background)
          Expanded(
            flex: 3,
            child: Container(
              width: double.infinity,
              color: Colors.grey.shade200, // Grey background as per image
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
              child: SingleChildScrollView(
                child: Wrap(
                  spacing: 20,
                  runSpacing: 20,
                  alignment: WrapAlignment.start,
                  children: availableLinks.map((link) {
                    return _SheetLinkItem(
                      link: link,
                      isAdded: false,
                      onTap: () => _addLink(link),
                    );
                  }).toList(),
                ),
              ),
            ),
          ),

          // Footer Buttons
          Container(
            padding: const EdgeInsets.all(20),
            color: Colors.grey.shade200, // Match bottom section
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _reset,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryTeal,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text('Reset'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => widget.onSave(selectedLinks),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryTeal,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text('Done'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SheetLinkItem extends StatelessWidget {
  final QuickLinkItemModel link;
  final bool isAdded;
  final VoidCallback onTap;

  const _SheetLinkItem({
    required this.link,
    required this.isAdded,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 60,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: AppColors.primaryTeal,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(link.icon, color: Colors.white, size: 24),
                ),
                if (isAdded)
                  Positioned(
                    top: -6,
                    right: -6,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.close,
                        size: 14,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                if (!isAdded)
                  Positioned(
                    top: -6,
                    left:
                        -6, // To match the "plus" style or just keep it simple
                    child: const SizedBox(),
                  ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              link.label.replaceAll('\n', ' '),
              textAlign: TextAlign.center,
              maxLines: 2,
              style: GoogleFonts.outfit(
                fontSize: 10,
                color: AppColors.textDark,
                fontWeight: isAdded ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AddPlaceholderItem extends StatelessWidget {
  const _AddPlaceholderItem();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 60,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.add, color: Colors.white, size: 24),
          ),
          const SizedBox(height: 6),
          Text(
            'Add',
            textAlign: TextAlign.center,
            style: GoogleFonts.outfit(
              fontSize: 10,
              color: Colors.grey.shade400,
            ),
          ),
        ],
      ),
    );
  }
}
