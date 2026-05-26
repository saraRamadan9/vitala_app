import 'package:flutter/material.dart';
import 'dart:async';
import 'package:go_router/go_router.dart';

import 'package:vitala_app/core/constants/color.dart';
import 'package:vitala_app/core/constants/style.dart';
import 'package:vitala_app/core/widgets/custom_skip.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash>
    with SingleTickerProviderStateMixin {
  double _opacity = 0;
  double _scale = 0.7;
  double _glowOpacity = 0;
  double _logoOffset = 20; 

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(milliseconds: 400), () {
      setState(() {
        _opacity = 1;
        _scale = 1;
        _glowOpacity = 1;
        _logoOffset = 0;
      });
    });

    Timer(const Duration(seconds: 4), () {
      if (mounted) {
        context.go('/onboarding');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primarycolor,
      body: Stack(
        children: [
          
          SkipButton(onTap: () {
            context.go('/onboarding');
          }),

          Center(
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 1200),
              opacity: _opacity,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 1200),
                    curve: Curves.easeOutBack,
                    transform: Matrix4.translationValues(0, _logoOffset, 0),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        
                        AnimatedOpacity(
                          duration: const Duration(seconds: 2),
                          opacity: _glowOpacity,
                          child: Image.asset(
                            'assets/Decorative elements.png',
                            height: 200,
                          ),
                        ),

                        AnimatedScale(
                          duration: const Duration(milliseconds: 1200),
                          curve: Curves.easeOutBack,
                          scale: _scale,
                          child: Image.asset(
                            'assets/logo 2.png',
                            height: 120,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    'vitala',
                    style: AppStyle.logoStyle,
                  ),

                  const SizedBox(height: 10),

                  Text(
                    'Connecting You To Better Health',
                    style: AppStyle.secandrtstyle,
                    textAlign: TextAlign.center,
                  ),

                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}