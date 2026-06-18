import 'package:freezed_annotation/freezed_annotation.dart';

part 'dropdown_item_model.freezed.dart';
/*
Contoh:

[
  DropdownItemModel(
    label: 'Laki-Laki',
    value: 'L',
  ),
]
*/
@freezed
abstract class DropdownItemModel with _$DropdownItemModel {
  const factory DropdownItemModel({
    required String label,
    required String value,
  }) = _DropdownItemModel;
}
