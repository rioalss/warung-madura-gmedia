import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:warung_madura_gmedia/common/gen/assets.gen.dart';
import 'package:warung_madura_gmedia/common/utils/extension/double_extension.dart';
import 'package:warung_madura_gmedia/common/widgets/empty_data.dart';
import 'package:warung_madura_gmedia/common/widgets/input.dart';
import 'package:warung_madura_gmedia/screen/category/presentation/controllers/category_controller.dart';
import 'package:warung_madura_gmedia/theme/color.dart';
import 'package:warung_madura_gmedia/theme/typography.dart';

class AllCategoryScreen extends StatefulWidget {
  const AllCategoryScreen({super.key, this.withDelete = false});
  final bool withDelete;

  @override
  State<AllCategoryScreen> createState() => _AllCategoryScreenState();
}

class _AllCategoryScreenState extends State<AllCategoryScreen> {
  final _search = TextEditingController();

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) {
        CategoryController.to.getCategory();
      },
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Category',
          style: Font.semiBold.fs20.grayscale800(),
        ),
        centerTitle: true,
      ),
      body: GetBuilder<CategoryController>(builder: (categoryController) {
        return SafeArea(
          child: Stack(
            children: [
              Positioned(
                  right: 0,
                  top: 0,
                  child: Image.asset(Assets.images.blurRight.path)),
              Positioned(
                  left: 0,
                  bottom: 0,
                  child: Image.asset(Assets.images.blurLeft.path)),
              RefreshIndicator(
                onRefresh: () async {
                  await categoryController.getCategory();
                  categoryController.filterCategory(_search.text);
                },
                child: CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16.w,
                        ),
                        child: Column(
                          children: [
                            32.h.kH,
                            Input(
                              controller: _search,
                              hint: 'Cari nama kategori ...',
                              borderColor: Colors.transparent,
                              filled: true,
                              filledColor: Colors.white,
                              borderRadius: 10,
                              prefixWidget: Padding(
                                padding: EdgeInsets.only(left: 8.w, right: 6.w),
                                child: SvgPicture.asset(
                                  Assets.icons.searchIcon.path,
                                  colorFilter: const ColorFilter.mode(
                                      BaseColor.blue400, BlendMode.srcIn),
                                ),
                              ),
                              onChanged: (value) =>
                                  categoryController.debouncer(
                                () {
                                  categoryController
                                      .filterCategory(value ?? '');
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (categoryController.filteredCategory.isEmpty)
                      SliverPadding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 16.w, vertical: 60.h),
                        sliver: const SliverToBoxAdapter(
                          child: EmptyData(
                            title: 'Tidak ada kategori',
                            subtitle: 'Coba ubah kata kunci pencarian Anda.',
                          ),
                        ),
                      )
                    else
                      SliverPadding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 16.w, vertical: 20.h),
                        sliver: SliverList.separated(
                          itemCount: categoryController.filteredCategory.length,
                          separatorBuilder: (_, __) => 10.h.kH,
                          itemBuilder: (context, index) {
                            final category =
                                categoryController.filteredCategory[index];
                            return Container(
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.7),
                                borderRadius: BorderRadius.circular(12.r),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.05),
                                    blurRadius: 5,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: ListTile(
                                title: Text(
                                  category.name ?? '-',
                                  style: Font.semiBold.fs16.grayscale800(),
                                ),
                                trailing: !widget.withDelete
                                    ? null
                                    : const Icon(
                                        Icons.delete_outline_outlined,
                                        color: BaseColor.red600,
                                      ),
                                onTap: () {
                                  if (!widget.withDelete) {
                                    Get.back(result: category);
                                  }
                                },
                              ),
                            );
                          },
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
