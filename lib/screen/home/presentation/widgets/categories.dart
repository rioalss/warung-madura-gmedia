import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:warung_madura_gmedia/common/data/model/category_model.dart';
import 'package:warung_madura_gmedia/common/gen/assets.gen.dart';
import 'package:warung_madura_gmedia/common/utils/extension/double_extension.dart';
import 'package:warung_madura_gmedia/theme/color.dart';
import 'package:warung_madura_gmedia/theme/typography.dart';

class ScrollableCategoryList extends StatefulWidget {
  final List<CategoryModel> categories;
  final ValueChanged<List<CategoryModel>>? onCategorySelected;

  const ScrollableCategoryList({
    super.key,
    this.categories = const [],
    this.onCategorySelected,
  });

  @override
  State<ScrollableCategoryList> createState() => _ScrollableCategoryListState();
}

class _ScrollableCategoryListState extends State<ScrollableCategoryList> {
  final ScrollController _scrollController = ScrollController();
  bool _showLeftArrow = false;
  bool _showRightArrow = false;

  final RxSet<int> _selectedIndexes = <int>{}.obs;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkScroll());
  }

  void _onScroll() => _checkScroll();

  void _checkScroll() {
    if (!_scrollController.hasClients) return;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final offset = _scrollController.offset;

    setState(() {
      _showLeftArrow = offset > 50;
      _showRightArrow = offset < maxScroll - 10;
    });
  }

  void _scrollBy(double offset) {
    _scrollController.animateTo(
      (_scrollController.offset + offset).clamp(
        _scrollController.position.minScrollExtent,
        _scrollController.position.maxScrollExtent,
      ),
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  void _onItemTap(int index) {
    // gunakan RxSet langsung tanpa setState
    if (_selectedIndexes.contains(index)) {
      _selectedIndexes.remove(index);
    } else {
      _selectedIndexes.add(index);
    }

    // callback daftar kategori terpilih
    final selectedCategories = _selectedIndexes
        .map((i) => widget.categories[i])
        .toList(growable: false);

    widget.onCategorySelected?.call(selectedCategories);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (_showLeftArrow) ...[
          AnimatedOpacity(
            opacity: _showLeftArrow ? 1 : 0,
            duration: const Duration(milliseconds: 200),
            child: _buildArrowButton(
              icon: Assets.icons.navigateNextIcon.path,
              onTap: () => _scrollBy(-150.w),
              rotate180: true,
            ),
          ),
          8.w.kW,
        ],
        Expanded(
          child: SizedBox(
            height: 32.h,
            child: ListView.separated(
              controller: _scrollController,
              scrollDirection: Axis.horizontal,
              itemCount: widget.categories.length,
              separatorBuilder: (_, __) => 8.w.kW,
              itemBuilder: (context, index) {
                final category = widget.categories[index];

                return Obx(() {
                  final isSelected = _selectedIndexes.contains(index);

                  return Bounceable(
                    onTap: () => _onItemTap(index),
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 250),
                      switchInCurve: Curves.easeOut,
                      switchOutCurve: Curves.easeIn,
                      transitionBuilder: (child, animation) {
                        return ScaleTransition(
                          scale: Tween<double>(begin: 0.95, end: 1.0).animate(
                            CurvedAnimation(
                                parent: animation, curve: Curves.easeOutBack),
                          ),
                          child:
                              FadeTransition(opacity: animation, child: child),
                        );
                      },
                      child: AnimatedContainer(
                        key: ValueKey<bool>(isSelected),
                        duration: const Duration(milliseconds: 200),
                        padding: EdgeInsets.symmetric(
                            vertical: 7.5.h, horizontal: 16.w),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8.r),
                          color: isSelected
                              ? BaseColor.blue100
                              : Colors.transparent,
                          border: Border.all(
                            color: isSelected
                                ? BaseColor.blue500
                                : BaseColor.grayscale300,
                          ),
                        ),
                        child: Text(
                          category.name ?? '-',
                          style: isSelected
                              ? Font.regular.fs14.blue600()
                              : Font.regular.fs14.grayscale600(),
                        ),
                      ),
                    ),
                  );
                });
              },
            ),
          ),
        ),
        if (_showRightArrow) ...[
          8.w.kW,
          AnimatedOpacity(
            opacity: _showRightArrow ? 1 : 0,
            duration: const Duration(milliseconds: 200),
            child: _buildArrowButton(
              icon: Assets.icons.navigateNextIcon.path,
              onTap: () => _scrollBy(150.w),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildArrowButton({
    required String icon,
    required VoidCallback onTap,
    bool rotate180 = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Transform.rotate(
        angle: rotate180 ? 3.1416 : 0,
        child: SizedBox(
          width: 16.w,
          height: 16.h,
          child: SvgPicture.asset(
            icon,
            fit: BoxFit.scaleDown,
            colorFilter: const ColorFilter.mode(
              BaseColor.blue500,
              BlendMode.srcIn,
            ),
          ),
        ),
      ),
    );
  }
}
