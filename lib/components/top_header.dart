import 'package:flutter/material.dart';

class TopHeader extends StatelessWidget {
  final void Function()? onTap;
  const TopHeader({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Row(
        children: [
          GestureDetector(
            onTap: onTap,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(50),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withAlpha(50),

                    blurRadius: 10,
                    offset: Offset(1, 5),
                  ),
                ],
              ),

              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Icon(Icons.arrow_back_ios_new, size: 19),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
