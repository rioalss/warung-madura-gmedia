import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:warung_madura_gmedia/common/data/model/category_model.dart';
import 'package:warung_madura_gmedia/common/data/model/file_exception.dart';
import 'package:warung_madura_gmedia/common/data/model/product_model.dart';
import 'package:warung_madura_gmedia/common/gen/assets.gen.dart';
import 'package:warung_madura_gmedia/common/utils/extension/double_extension.dart';
import 'package:warung_madura_gmedia/common/utils/extension/int_extension.dart';
import 'package:warung_madura_gmedia/common/utils/extension/string_extension.dart';
import 'package:warung_madura_gmedia/common/utils/functions.dart';
import 'package:warung_madura_gmedia/common/utils/input_formatter.dart';
import 'package:warung_madura_gmedia/common/widgets/button.dart';
import 'package:warung_madura_gmedia/common/widgets/input.dart';
import 'package:warung_madura_gmedia/screen/category/presentation/controllers/category_controller.dart';
import 'package:warung_madura_gmedia/screen/category/presentation/screen/all_category_screen.dart';
import 'package:warung_madura_gmedia/screen/product/presentation/controllers/product_controller.dart';
import 'package:warung_madura_gmedia/theme/color.dart';
import 'package:warung_madura_gmedia/theme/typography.dart';

class BsAddProduct extends StatefulWidget {
  const BsAddProduct({
    super.key,
    this.productModel,
  });
  final ProductModel? productModel;

  /// Static function to show modal
  static Future<void> show(BuildContext context,
      {ProductModel? productModel}) async {
    return showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => BsAddProduct(productModel: productModel),
    );
  }

  @override
  State<BsAddProduct> createState() => _BsAddProductState();
}

class _BsAddProductState extends State<BsAddProduct> {
  final _key = GlobalKey<FormState>();
  late TextEditingController _name;
  late TextEditingController _price;
  late TextEditingController _category;
  XFile? _img;
  String? _errorText;
  CategoryModel? categoryModel;
  String? _errorTextCategory;

  @override
  void initState() {
    _name = TextEditingController(text: widget.productModel?.name);
    _price = TextEditingController(text: widget.productModel?.price?.toRupiah);
    categoryModel = CategoryController.to.listCategory.firstWhereOrNull(
        (element) => element.id == widget.productModel?.categoryId);
    _category = TextEditingController(text: categoryModel?.name);
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) {
        if (widget.productModel?.pictureUrl != null) {
          _img = XFile(widget.productModel!.pictureUrl!);
        }
        setState(() {});
      },
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(24.r),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(24.r),
          ),
        ),
        child: Form(
          key: _key,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(Assets.icons.dragLineBsIcon.path),
              24.h.kH,
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  widget.productModel == null
                      ? 'Tambah Produk'
                      : 'Update Produk',
                  style: Font.bold.fs20.grayscale800(),
                ),
              ),
              14.h.kH,
              Bounceable(
                onTap: () async {
                  try {
                    XFile? res = await pickImageFile(maxFileSizeInMB: 1);
                    if (res != null) {
                      setState(() {
                        _img = res;
                        _errorText = null;
                      });
                    }
                  } on PickFileException catch (e) {
                    setState(() => _errorText = e.message);
                  } catch (e) {
                    setState(() => _errorText = e.toString());
                  }
                },
                child: DottedBorder(
                  borderType: BorderType.RRect,
                  radius: const Radius.circular(10),
                  padding: EdgeInsets.all(37.r),
                  color: _errorText != null
                      ? BaseColor.red600
                      : BaseColor.borderDotted,
                  dashPattern: const [13, 8],
                  child: AnimatedSwitcher(
                    duration: 300.milliseconds,
                    switchInCurve: Curves.easeOutCubic,
                    switchOutCurve: Curves.easeInCubic,
                    transitionBuilder: (child, animation) {
                      return FadeTransition(
                        opacity: animation,
                        child: ScaleTransition(scale: animation, child: child),
                      );
                    },
                    child: _img == null
                        ? _buildUploadPlaceholder()
                        : _buildImagePreview(),
                  ),
                ),
              ),
              if (_errorText != null) ...[
                4.h.kH,
                Padding(
                  padding: EdgeInsets.only(left: 14.w),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      _errorText ?? '',
                      style: Font.semiBold.fs10.red600(),
                    ),
                  ),
                )
              ],
              14.h.kH,
              Input(
                controller: _name,
                label: 'Nama Produk',
                hint: 'Contoh: Sate',
                validator: (value) {
                  final input = value?.trim() ?? '';

                  if (input.isEmpty) {
                    return 'Nama produk tidak boleh kosong.';
                  }
                  return null;
                },
              ),
              14.h.kH,
              Input(
                controller: _price,
                label: 'Harga',
                hint: 'Rp',
                inputFormatters: [
                  NumericInputFormatter(),
                  CurrencyInputFormatter(),
                ],
                keyboardType: TextInputType.number,
                validator: (value) {
                  final input = value?.replaceAll(RegExp(r'[^0-9]'), '') ?? '';

                  if (input.isEmpty) {
                    return 'Harga tidak boleh kosong.';
                  }

                  final price = int.tryParse(input);
                  if (price == null) {
                    return 'Harga tidak valid.';
                  }

                  if (price <= 0) {
                    return 'Harga harus lebih dari 0.';
                  }
                  return null;
                },
              ),
              14.h.kH,
              Input(
                controller: _category,
                label: 'Pilih Kategori',
                hint: 'Contoh: Makanan manis',
                readOnly: true,
                errorText: _errorTextCategory,
                onTap: () async {
                  CategoryModel? res =
                      await Get.to(() => const AllCategoryScreen());
                  if (res != null) {
                    setState(() {
                      _errorTextCategory = null;
                      categoryModel = res;
                      _category.text = res.name ?? '';
                    });
                  }
                },
                suffixWidget: const Icon(Icons.keyboard_arrow_down),
              ),
              14.h.kH,
              30.h.kH,
              Row(
                children: [
                  Expanded(
                    child: Button(
                      onPressed: () {
                        Get.back();
                      },
                      text: 'Batal',
                      outline: true,
                    ),
                  ),
                  24.w.kW,
                  Obx(() {
                    if (ProductController.to.status.value ==
                        ProductStatus.loading) {
                      return const Expanded(
                        child: LoadingButton(),
                      );
                    }
                    return Expanded(
                      child: Button(
                        onPressed: () async {
                          if (_img == null) {
                            _errorText = 'File gambar tidak boleh kosong.';
                            setState(() {});
                          }
                          if (categoryModel == null) {
                            _errorTextCategory = 'Tidak ada kategori';
                            setState(() {});
                          }
                          if ((_key.currentState?.validate() ?? false) &&
                              (categoryModel != null) &&
                              (_img != null)) {
                            Get.back();
                            await .5.delay();
                            if (widget.productModel == null) {
                              ProductController.to.createProduct(
                                  categoryId: categoryModel?.id ?? '',
                                  name: _name.text,
                                  price: _price.text.takeNumber ?? 0,
                                  picture: File(_img?.path ?? ''));
                            } else {
                              ProductController.to.updateProduct(
                                  id: widget.productModel?.id ?? '',
                                  categoryId: categoryModel?.id ?? '',
                                  name: _name.text,
                                  price: _price.text.takeNumber ?? 0,
                                  picture: File(_img?.path ?? ''));
                            }
                          }
                        },
                        text: widget.productModel == null ? 'Tambah' : 'Update',
                      ),
                    );
                  }),
                ],
              ),
              Padding(
                  padding: EdgeInsets.only(
                      bottom: MediaQuery.of(context).viewInsets.bottom))
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUploadPlaceholder() {
    return Container(
      key: const ValueKey('upload-placeholder'),
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 36.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Column(
        children: [
          SvgPicture.asset(Assets.icons.addFillIcon.path),
          8.h.kH,
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              text: "Seret & Letakkan atau ",
              style: Font.medium.fs12.grayscale800(),
              children: [
                TextSpan(
                  text: "Pilih File",
                  style: Font.medium.fs12.blue400(),
                ),
                const TextSpan(text: " untuk diunggah"),
              ],
            ),
          ),
          8.h.kH,
          Text(
            "Format yang didukung: JPG & PNG\nUkuran file maksimum 5MB",
            textAlign: TextAlign.center,
            style: Font.regular.fs10.grayscale600(),
          ),
        ],
      ),
    );
  }

  Widget _buildImagePreview() {
    final path = _img!.path;
    final isNetwork = path.startsWith('http');

    return Container(
      key: const ValueKey('image-preview'),
      width: double.infinity,
      height: 158.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.r),
        color: Colors.white,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10.r),
        child: Stack(
          fit: StackFit.expand,
          children: [
            isNetwork
                ? CachedNetworkImage(
                    imageUrl: path,
                    fit: BoxFit.cover,
                    errorWidget: (context, url, error) =>
                        const Icon(Icons.image_not_supported_outlined),
                    progressIndicatorBuilder: (context, url, progress) =>
                        SizedBox(
                      height: 50,
                      width: 50,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: CircularProgressIndicator(
                          value: progress.progress,
                          valueColor:
                              const AlwaysStoppedAnimation(BaseColor.blue500),
                        ),
                      ),
                    ),
                  )
                : Image.file(
                    File(path),
                    fit: BoxFit.cover,
                  ),
            Positioned(
              right: 8.w,
              top: 8.h,
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _img = null;
                  });
                },
                child: Container(
                  padding: EdgeInsets.all(4.r),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.5),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.close, color: Colors.white, size: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
