import 'package:flutter/material.dart';
import 'package:ims/theme/app_colors.dart';

class HeaderScreen extends StatelessWidget {
  const HeaderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      backgroundColor: AppColors.bg,
      expandedHeight: 100,
      floating: true,
      snap: true,
      flexibleSpace: FlexibleSpaceBar(
        titlePadding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
        title: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // Logo mark
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.indigo, AppColors.indigoLight],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.inventory_2_rounded, color: Colors.white, size: 15),
            ),
            const SizedBox(width: 10),
            const Text('Inventra', style: TextStyle(
              fontFamily: 'Sora',
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: AppColors.text0,
              letterSpacing: -0.7,
            )),
          ],
        ),
      ),
      actions: [
        Consumer<InventoryProvider>(
          builder: (_, p, __) => p.lowStockItems.isNotEmpty
              ? _NotificationBell(count: p.lowStockItems.length)
              : IconButton(
            icon: const Icon(Icons.notifications_none_rounded, color: AppColors.text2),
            onPressed: () {},
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(right: 16),
          child: GestureDetector(
            onTap: () {},
            child: Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF5B5BD6), Color(0xFF9333EA)],
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Center(child: Text('U', style: TextStyle(
                fontFamily: 'Sora',
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ))),
            ),
          ),
        ),
      ],
    );;
  }
}


// Sub-Widgets


class _NotificationBell extends StatelessWidget {
  final int count;
  const _NotificationBell({required this.count});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        IconButton(
          icon: const Icon(Icons.notifications_rounded, color: AppColors.text1),
          onPressed: () {},
        ),
        Positioned(
          top: 8, right: 8,
          child: Container(
            width: 16,
            height: 16,
            decoration: const BoxDecoration(color: AppColors.amber, shape: BoxShape.circle),
            child: Center(child: Text('$count', style: const TextStyle(
              fontFamily: 'Sora', fontSize: 9, fontWeight: FontWeight.w700, color: Colors.black,
            ))),
          ),
        ),
      ],
    );
  }
}