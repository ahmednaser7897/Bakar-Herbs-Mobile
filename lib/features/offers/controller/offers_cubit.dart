import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:bakar_herbs/core/cubits/list_cubit.dart';
import 'package:bakar_herbs/core/cubits/load_cubit.dart';

import '../data/models/offer_model.dart';
import '../data/repository/offers_repository.dart';

@injectable
class OffersCubit extends ListCubit<OfferModel> {
  final OffersRepository _repository;
  OffersCubit(this._repository);

  static OffersCubit get(BuildContext context) => context.read<OffersCubit>();

  @override
  ApiResult<List<OfferModel>> fetchPage(Map<String, dynamic> query) =>
      _repository.getOffers(query);

  @override
  ApiResult<bool> deleteItem(OfferModel item) =>
      _repository.deleteOffer(item.id!);
}
