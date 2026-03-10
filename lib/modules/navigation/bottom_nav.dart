import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

class BottomNav extends StatelessWidget {
  final int currentIndex;
  final Function (int) onTap;

  @override
  const BottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap
  });

  static const items = [
    (icon: Icons.home_outlined, active: Icons.home_rounded, label: "Home"),
    (icon: Icons.inventory_2_outlined, active: Icons.inventory_2_rounded, label: "Items"),
    (icon: Icons.category_outlined, active: Icons.category_rounded, label: "Categories"),
    (icon: Icons.settings_outlined, active: Icons.settings_rounded, label: "Settings"),
  ];


  @override
  Widget build(BuildContext context) {
      return Container(
        decoration: const BoxDecoration(
          color: AppColors.surface0,
          border: Border(top: BorderSide(color: AppColors.border, width: 1)),
        ),
        child:  SafeArea(
          top: false,
            child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(
                items.length,(i){
                 final item = items[i];
                 final isActive = i == currentIndex;
                 return GestureDetector(
                 onTap: () {
                   onTap(i);
                   debugPrint('Index checking = $i');
                 },
                  behavior: HitTestBehavior.opaque,
                   child: AnimatedContainer(
                     duration: const Duration(milliseconds: 180),
                     curve: Curves.easeOut,
                     padding: EdgeInsets.symmetric(
                       horizontal: isActive ? 18 : 14,
                       vertical: 8,
                     ),
                     decoration: BoxDecoration(
                       color: isActive ? AppColors.indigoDim : Colors.transparent,
                       borderRadius: BorderRadius.circular(10),
                     ),
                     child: Row(
                       mainAxisSize: MainAxisSize.min,
                       children: [
                         Icon(
                           isActive ? item.active : item.icon,
                           color: isActive ? AppColors.indigo : AppColors.text2,
                           size: 20,
                         ),
                         AnimatedSize(
                           duration: const Duration(milliseconds: 180),
                           curve: Curves.easeOut,
                           child: isActive
                               ? Row(children: [
                             const SizedBox(width: 7),
                             Text(item.label, style: const TextStyle(
                               fontFamily: 'Sora',
                               fontSize: 12,
                               fontWeight: FontWeight.w600,
                               color: AppColors.indigo,
                             )),
                           ])
                               : const SizedBox.shrink(),
                         ),
                       ],
                     ),
                   ),
                 );
                }
                )
              ),
            ),

        ),
      );
  }
}
