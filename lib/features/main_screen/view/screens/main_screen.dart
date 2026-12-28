import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/core/app_cubit/app_cubit.dart';
import 'package:bakar_herbs/core/app_cubit/app_state.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/features/componnents/internet_check_screen.dart';
import 'package:bakar_herbs/features/main_screen/controller/main_screen_cubit.dart';
import 'package:bakar_herbs/features/main_screen/controller/main_screen_state.dart';
import 'package:bakar_herbs/features/main_screen/view/widgets/quick_add_sheet.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<MainScreenCubit>(),
      child: BlocBuilder<AppCubit, AppState>(
        builder: (context, _) => BlocBuilder<MainScreenCubit, MainScreenState>(
          builder: (context, state) {
            final cubit = MainScreenCubit.get(context);
            return InternetCheckWidget(
              child: PopScope(
                // Back goes to the home tab first, then out of the app
                canPop: cubit.index == 0,
                onPopInvokedWithResult: (didPop, _) {
                  if (!didPop) cubit.changeMainScreen(0);
                },
                child: Scaffold(
                  body: SafeArea(
                    bottom: false,
                    child: KeyedSubtree(
                      key: ValueKey('${cubit.index}-${cubit.refreshCount}'),
                      child: cubit.screens[cubit.index],
                    ),
                  ),
                  floatingActionButton: FloatingActionButton(
                    heroTag: null,
                    shape: const CircleBorder(),
                    elevation: 3,
                    backgroundColor: AppColors.secondary,
                    foregroundColor: AppColors.white,
                    tooltip: 'Add'.tr(),
                    onPressed: () async {
                      final route = await showQuickAddSheet(context);
                      if (route == null || !context.mounted) return;
                      await Navigator.pushNamed(context, route);
                      cubit.refresh();
                    },
                    child: const Icon(Icons.add_rounded, size: 30),
                  ),
                  floatingActionButtonLocation:
                      FloatingActionButtonLocation.centerDocked,
                  bottomNavigationBar: AnimatedBottomNavigationBar.builder(
                    backgroundColor: AppColors.backGround2,
                    height: 64,
                    itemCount: cubit.screens.length,
                    tabBuilder: (int index, bool isActive) {
                      final color = isActive
                          ? AppColors.primary
                          : AppColors.unSelectedNav;
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(cubit.icons[index], size: 24, color: color),
                          const SizedBox(height: 2),
                          Text(
                            cubit.titles[index].tr(),
                            style: AppTextStyle.smallBody.copyWith(
                              color: color,
                              fontWeight: isActive
                                  ? FontWeight.bold
                                  : FontWeight.w500,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      );
                    },
                    activeIndex: cubit.index,
                    splashRadius: 0,
                    notchSmoothness: NotchSmoothness.softEdge,
                    gapLocation: GapLocation.center,
                    leftCornerRadius: 20,
                    rightCornerRadius: 20,
                    shadow: BoxShadow(
                      color: AppColors.shadowColor,
                      blurRadius: 16,
                    ),
                    onTap: cubit.changeMainScreen,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
