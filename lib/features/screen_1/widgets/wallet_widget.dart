import 'package:flutter/material.dart';
import 'package:shahwaz/core/assets_manager/images.dart';
import 'package:shahwaz/core/utils/constant/app_color.dart';

class WalletWidget extends StatefulWidget {
  final VoidCallback? onAnimationComplete;
  const WalletWidget({super.key, this.onAnimationComplete});

  @override
  State<WalletWidget> createState() => _WalletWidgetState();
}

class _WalletWidgetState extends State<WalletWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  late Animation<double> _logoScale;
  late Animation<double> _logoTranslate;
  late Animation<double> _blinkitTranslate;
  late Animation<double> _moneyTranslate;
  late Animation<double> _blinkitOpacity;
  late Animation<double> _moneyOpacity;
  late Animation<double> _textSpace;
  late Animation<double> _textScale;

  bool isAnimationCompleted = false;

  @override
  void initState() {
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    );
    _logoScale = Tween<double>(begin: 1.2, end: 1.2).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.0, 0.4)),
    );

    _logoTranslate = TweenSequence([
      TweenSequenceItem(
        tween: Tween(
          begin: -50.0,
          end: 40.0,
        ).chain(CurveTween(curve: Curves.easeOut)),
        weight: 40,
      ),

      TweenSequenceItem(
        tween: ConstantTween(40.0).chain(CurveTween(curve: Curves.bounceOut)),
        weight: 50,
      ),

      TweenSequenceItem(tween: Tween(begin: 40.0, end: -50.0), weight: 40),
    ]).animate(_controller);

    _blinkitTranslate = TweenSequence([
      TweenSequenceItem(
        tween: Tween(
          begin: 40.0,
          end: -0.0,
        ).chain(CurveTween(curve: Curves.decelerate)),
        weight: 40,
      ),
    ]).animate(_controller);

    _moneyTranslate = TweenSequence([
      TweenSequenceItem(
        tween: Tween(
          begin: 40.0,
          end: -10.0,
        ).chain(CurveTween(curve: Curves.bounceIn)),
        weight: 40,
      ),
    ]).animate(_controller);

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() {
          isAnimationCompleted = true;
        });
        widget.onAnimationComplete?.call();
      }
    });
    _blinkitOpacity = Tween<double>(begin: 0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.6, 0.8)),
    );

    _moneyOpacity = Tween<double>(begin: 0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.6, 0.8)),
    );

    _textSpace = Tween<double>(begin: 8, end: 5).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.6, 0.8)),
    );

    _textScale = Tween<double>(begin: 2, end: 1.3).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.6, curve: Curves.slowMiddle),
      ),
    );

    _controller.forward();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Column(
          children: [
            Transform.translate(
              offset: Offset(0, _logoTranslate.value),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Transform.scale(
                    scale: _logoScale.value,
                    child: SizedBox(
                      height: 80,
                      width: 80,
                      child: Image.asset(AppImages.wallet),
                    ),
                  ),
                  _textWidget(),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _textWidget() {
    return Column(
      children: [
        SizedBox(height: 10),
        Transform.translate(
          offset: Offset(0, _blinkitTranslate.value),
          child: Transform.scale(
            scale: _textScale.value,
            child: Opacity(
              opacity: _blinkitOpacity.value,
              child: Text(
                "blinkit",
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: AppColors.white.withValues(alpha: 0.7),
                  fontSize: 22,
                  letterSpacing: 0,
                ),
              ),
            ),
          ),
        ),
        Transform.translate(
          offset: Offset(0, _moneyTranslate.value),
          child: Opacity(
            opacity: _moneyOpacity.value,
            child: Text(
              "MONEY",
              style: TextStyle(
                fontWeight: FontWeight.w900,
                color: AppColors.white.withValues(alpha: 0.7),
                fontSize: 40,
                letterSpacing: _textSpace.value,
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
