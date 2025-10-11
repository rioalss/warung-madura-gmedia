import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:warung_madura_gmedia/common/gen/assets.gen.dart';
import 'package:warung_madura_gmedia/common/gen/fonts.gen.dart' as font;
import 'package:warung_madura_gmedia/common/utils/extension/double_extension.dart';
import 'package:warung_madura_gmedia/common/widgets/button.dart';
import 'package:warung_madura_gmedia/screen/auth/presentation/controllers/auth_controller.dart';
import 'package:warung_madura_gmedia/screen/main/presentation/widgets/bottom_nav_widget.dart';
import 'package:warung_madura_gmedia/screen/profile/presentation/controllers/profile_controller.dart';
import 'package:warung_madura_gmedia/screen/profile/presentation/widgets/bs_confirm.dart';
import 'package:warung_madura_gmedia/theme/color.dart';
import 'package:warung_madura_gmedia/theme/typography.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GetBuilder<AuthController>(builder: (authC) {
        return GetBuilder<ProfileController>(builder: (profileC) {
          return SafeArea(
            child: SizedBox.expand(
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
                  Positioned.fill(
                    child: RefreshIndicator(
                      onRefresh: () async {
                        await profileC.getMe();
                      },
                      child: CustomScrollView(
                        slivers: [
                          SliverToBoxAdapter(
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16.w),
                              child: Column(
                                children: [
                                  150.h.kH,
                                  Container(
                                    width: 200.w,
                                    height: 200.h,
                                    clipBehavior: Clip.antiAlias,
                                    decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: GradientBoxBorder(
                                        width: 5,
                                        gradient: LinearGradient(
                                          colors: [
                                            BaseColor.blue200,
                                            BaseColor.blue400,
                                          ],
                                        ),
                                      ),
                                    ),
                                    child: Image.asset(
                                      Assets.images.pp.path,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  10.h.kH,
                                  Text(
                                    profileC.userModel?.name ?? '-',
                                    style: Font.bold.fs35.grayscale700
                                        .family(font.FontFamily.inter),
                                  ),
                                  3.h.kH,
                                  Text(
                                    profileC.userModel?.email ?? '-',
                                    style: Font.semiBold.fs15.grayscale500
                                        .family(font.FontFamily.inter),
                                  ),
                                  40.h.kH,
                                  Button(
                                    onPressed: () async {
                                      bool? res = await BsConfirm.show(context);
                                      if (res != null && res) {
                                        await .3.delay();
                                        authC.logout();
                                      }
                                    },
                                    text: 'Logout',
                                    outline: true,
                                  ),
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
          );
        });
      }),
      bottomNavigationBar: const BottomNavWidget(),
    );
  }
}
