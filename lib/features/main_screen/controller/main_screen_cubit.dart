import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:bakar_herbs/features/home/view/screens/home_screen.dart';
import 'package:bakar_herbs/features/more/view/screens/more_screen.dart';
import 'package:bakar_herbs/features/products/view/screens/products_screen.dart';
import 'package:bakar_herbs/features/purchases/view/screens/purchases_screen.dart';

import 'main_screen_state.dart';

@injectable
class MainScreenCubit extends Cubit<MainScreenState> {
  MainScreenCubit() : super(MainScreenInitState());

  static MainScreenCubit get(BuildContext context) =>
      context.read<MainScreenCubit>();

  final List<Widget> screens = const [
    HomeScreen(),
    ProductsScreen(),
    PurchasesScreen(),
    MoreScreen(),
  ];
  final List<String> titles = ["Home", "Products", "Purchases", "More"];
  final List<IconData> icons = [
    Icons.home_rounded,
    Icons.spa_rounded,
    Icons.local_shipping_rounded,
    Icons.grid_view_rounded,
  ];

  int index = 0;

  // A new number builds the open tab again, so it asks for its data again
  int refreshCount = 0;

  void changeMainScreen(int index) {
    this.index = index;
    emit(ChangeScreenLoaded());
  }

  void refresh() {
    refreshCount++;
    emit(ChangeScreenLoaded());
  }
}
