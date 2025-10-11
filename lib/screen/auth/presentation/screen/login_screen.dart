import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:warung_madura_gmedia/common/gen/assets.gen.dart';
import 'package:warung_madura_gmedia/common/utils/extension/double_extension.dart';
import 'package:warung_madura_gmedia/common/widgets/button.dart';
import 'package:warung_madura_gmedia/common/widgets/input.dart';
import 'package:warung_madura_gmedia/screen/auth/presentation/controllers/auth_controller.dart';
import 'package:warung_madura_gmedia/screen/auth/presentation/widgets/background_gradient_widget.dart';
import 'package:warung_madura_gmedia/screen/auth/presentation/widgets/image_background_widget.dart';
import 'package:warung_madura_gmedia/theme/typography.dart';

import 'package:warung_madura_gmedia/common/gen/fonts.gen.dart' as gen;

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _obscure = true;
  final _key = GlobalKey<FormState>();

  final ValueNotifier<bool> _disabled = ValueNotifier<bool>(true);
  late TextEditingController _email;
  late TextEditingController _password;

  @override
  void initState() {
    _email = TextEditingController();
    _password = TextEditingController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Form(
          autovalidateMode: AutovalidateMode.onUserInteraction,
          key: _key,
          child: SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            child: SizedBox(
              height: Get.height,
              width: Get.width,
              child: Stack(
                children: [
                  const Positioned.fill(
                    child: BackgroundGradientWidget(
                      stops: [0, .5],
                    ),
                  ),
                  const ImageBackgroundWidget(),
                  Positioned(
                    top: 200.h,
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      padding: EdgeInsets.all(24.r),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(24.r),
                        ),
                      ),
                      child: Column(
                        children: [
                          Text(
                            'Selamat Datang di MASPOS',
                            style: Font.semiBold.fs24.textPrimary
                                .family(gen.FontFamily.inter)
                                .copyWith(
                                  letterSpacing: -24 * 0.02,
                                  height: 32 / 24,
                                ),
                          ),
                          12.h.kH,
                          Text(
                            'Masuk untuk klola bisnis kamu dengan mudah dan efisien. MASPOS hadirkan solusi point-of-sale terbaik untuk kemudahan operasional sehari-hari.',
                            style: Font.regular.fs14.textSecondary
                                .family(gen.FontFamily.inter)
                                .copyWith(
                                  letterSpacing: -14 * 0.01,
                                  height: 24 / 14,
                                ),
                          ),
                          32.h.kH,
                          Input(
                            controller: _email,
                            label: 'Email',
                            hint: 'Email',
                            keyboardType: TextInputType.emailAddress,
                            onChanged: (_) => _disabled.value = _isDisabled(),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                _disabled.value = true;
                                return 'Email tidak boleh kosong';
                              }
                              if (!value.isEmail) {
                                _disabled.value = true;
                                return 'Format email tidak valid';
                              }
                              return null;
                            },
                          ),
                          24.h.kH,
                          Input(
                            controller: _password,
                            label: 'Password',
                            hint: 'Password',
                            maxLines: 1,
                            obscureText: _obscure,
                            onChanged: (_) => _disabled.value = _isDisabled(),
                            suffixWidget: GestureDetector(
                              onTap: () {
                                setState(() {
                                  _obscure = !_obscure;
                                });
                              },
                              child: AnimatedSwitcher(
                                duration: .2.seconds,
                                switchInCurve: Curves.easeOut,
                                switchOutCurve: Curves.easeIn,
                                transitionBuilder: (Widget child,
                                    Animation<double> animation) {
                                  return FadeTransition(
                                    opacity: animation,
                                    child: ScaleTransition(
                                      scale: Tween<double>(begin: 0.8, end: 1.0)
                                          .animate(animation),
                                      child: child,
                                    ),
                                  );
                                },
                                child: SvgPicture.asset(
                                  key: ValueKey(_obscure),
                                  _obscure
                                      ? Assets.icons.eyeFillIcon.path
                                      : Assets.icons.eyeClosedIcons.path,
                                  width: 16,
                                  height: 16,
                                  fit: BoxFit.scaleDown,
                                ),
                              ),
                            ),
                          ),
                          32.h.kH,
                          GetBuilder<AuthController>(builder: (authC) {
                            return Obx(() {
                              if (authC.status.value == AuthStatus.loading) {
                                return const LoadingButton();
                              }
                              return ValueListenableBuilder(
                                  valueListenable: _disabled,
                                  builder: (context, _, __) {
                                    return Button(
                                      onPressed: () {
                                        if (_key.currentState?.validate() ??
                                            false) {
                                          authC.login(
                                              email: _email.text,
                                              password: _password.text);
                                        }
                                      },
                                      text: 'Masuk',
                                      disabled: _disabled.value,
                                    );
                                  });
                            });
                          }),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  bool _isDisabled() {
    return _email.text.isEmpty || _password.text.isEmpty;
  }
}
