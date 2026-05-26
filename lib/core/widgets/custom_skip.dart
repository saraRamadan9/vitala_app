import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vitala_app/core/routing/app_routes.dart';

class SkipButton extends StatelessWidget {
  final VoidCallback onTap;

  const SkipButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 40,
      right: 20,
      child: GestureDetector(
        onTap: onTap,
        child: TextButton(
          onPressed: () {
            GoRouter.of(context).pushNamed(AppRoutes.selectionscreen);
          },
          child: Text("Skip",style: TextStyle(fontSize: 24, fontWeight: FontWeight.w200 , color: Colors.white,),),
        ),
      ),
    );
  }
}
