import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:shahwaz/core/assets_manager/lotties.dart';
import 'package:shahwaz/core/utils/constant/app_color.dart';
import 'package:shahwaz/core/utils/constant/app_constant.dart';
import 'package:shahwaz/core/utils/widgets/buttons/primary_button.dart';
import 'package:shahwaz/core/utils/widgets/buttons/transparent_button.dart';
import 'package:shahwaz/features/screen_1/widgets/custom_appbar.dart';
import 'package:shahwaz/features/screen_1/widgets/feature_tile_widget.dart';
import 'package:shahwaz/features/screen_1/widgets/gift_cart.dart';
import 'package:shahwaz/features/screen_1/widgets/wallet_widget.dart';

class Screen1 extends StatefulWidget {
  const Screen1({super.key});

  @override
  State<Screen1> createState() => _Screen1State();
}

class _Screen1State extends State<Screen1> with SingleTickerProviderStateMixin {
  final List<Widget> _featureList = [];

  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();

  late AnimationController _controller;

  bool isAnimationCompleted = false;
  bool celebrate = false;
  late Animation<Offset> _listSlide;
  late Animation<double> _fadeAnimation;

  void _addFeatures() async {
    List<FeatureTile> features = [
      FeatureTile(
        title: "Single tap payments",
        description: "Enjoy seamless payments without OTPs",
        icon: Icons.touch_app,
      ),
      FeatureTile(
        title: "Zero failures",
        description: "Never miss an order due to payment issues",
        icon: Icons.verified_user,
      ),
      FeatureTile(
        title: "Real-time refunds",
        description: "Blinkit Money refunds are instant!",
        icon: Icons.currency_rupee,
      ),
    ];

    Future future = Future(() {});

    for (FeatureTile feature in features) {
      future = future.then((_) {
        return Future.delayed(const Duration(milliseconds: 400), () {
          _featureList.add(feature);

          _listKey.currentState?.insertItem(_featureList.length - 1);
        });
      });
    }
  }

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    );

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() {
          isAnimationCompleted = true;
        });
      }
    });
    _listSlide = Tween<Offset>(begin: const Offset(0, 0.6), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _controller,
            curve: const Interval(0.6, 1.0, curve: Curves.easeInOut),
          ),
        );

    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.85, 1.0, curve: Curves.easeIn),
      ),
    );
    Future.delayed(const Duration(milliseconds: 3000), () {
      _controller.forward();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Stack(
            alignment: Alignment.topCenter,
            children: [
              Column(
                children: [
                  SizedBox(
                    height: 130,
                    child: Stack(
                      children: [
                        const CustomAppbar(),
                        Positioned(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppConstant.appHorizontalPad,
                              vertical: AppConstant.appVerticalPad,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                TransparentButton(
                                  onTap: () {},
                                  icon: Icons.keyboard_arrow_left_outlined,
                                ),
                                AnimatedOpacity(
                                  duration: const Duration(milliseconds: 300),
                                  opacity: isAnimationCompleted ? 1 : 0,
                                  child: IgnorePointer(
                                    ignoring: !isAnimationCompleted,
                                    child: TransparentButton(
                                      onTap: () {},
                                      icon: Icons.settings,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  WalletWidget(
                    onAnimationComplete: () {
                      _addFeatures();
                      setState(() {
                        celebrate = true;
                      });
                    },
                  ),
                  AnimatedList(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    initialItemCount: _featureList.length,
                    key: _listKey,
                    itemBuilder: (context, index, animation) {
                      return SlideTransition(
                        position: _listSlide,
                        child: _featureList[index],
                      );
                    },
                  ),
                  FadeTransition(
                    opacity: _fadeAnimation,
                    child: Column(
                      children: [
                        SizedBox(height: 15),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppConstant.appHorizontalPad,
                          ),
                          child: SizedBox(
                            width: double.infinity,
                            height: 45,
                            child: PrimaryButton(
                              borderRadius: 8,
                              buttonText: 'Add Money',
                              onPressed: () {},
                            ),
                          ),
                        ),
                        SizedBox(height: 15),
                        GiftCart(
                          description:
                              'Enter gift card details to claim your gift card',
                          title: 'Claim gift card',
                          icon: Icons.card_giftcard,
                        ),
                        SizedBox(height: 20),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Text(
                            textAlign: TextAlign.center,
                            "Enjoy seamless one tap payments",
                            style: TextStyle(
                              fontWeight: FontWeight.w900,
                              color: AppColors.white.withValues(alpha: 0.2),
                              fontSize: 34,
                              letterSpacing: 2,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              if (celebrate)
                SizedBox(
                  width: double.infinity,
                  height: MediaQuery.of(context).size.height * 0.40,
                  child: Lottie.asset(
                    AppLotties.celebration,
                    repeat: false,
                    fit: BoxFit.contain,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
