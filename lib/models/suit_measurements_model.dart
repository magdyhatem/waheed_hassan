import 'package:flutter/foundation.dart';

@immutable
class SuitMeasurementsModel {
  // Jacket (الجاكيت)
  final String jacketQuickSize;
  final String chest;
  final String shoulders;
  final String jacketSleeve;
  final String jacketLength;

  // Shirt (القميص)
  final String shirtQuickSize;
  final String neck;
  final String shirtChest;
  final String shirtSleeve;

  // Pants (البنطلون)
  final String pantsQuickSize;
  final String waist;
  final String hip;
  final String inseam;
  final String pantsLength;

  const SuitMeasurementsModel({
    this.jacketQuickSize = '',
    this.chest = '94',
    this.shoulders = '44',
    this.jacketSleeve = '62',
    this.jacketLength = '70',
    this.shirtQuickSize = '',
    this.neck = '39',
    this.shirtChest = '94',
    this.shirtSleeve = '62',
    this.pantsQuickSize = '',
    this.waist = '39',
    this.hip = '94',
    this.inseam = '62',
    this.pantsLength = '62',
  });

  SuitMeasurementsModel copyWith({
    String? jacketQuickSize,
    String? chest,
    String? shoulders,
    String? jacketSleeve,
    String? jacketLength,
    String? shirtQuickSize,
    String? neck,
    String? shirtChest,
    String? shirtSleeve,
    String? pantsQuickSize,
    String? waist,
    String? hip,
    String? inseam,
    String? pantsLength,
  }) {
    return SuitMeasurementsModel(
      jacketQuickSize: jacketQuickSize ?? this.jacketQuickSize,
      chest: chest ?? this.chest,
      shoulders: shoulders ?? this.shoulders,
      jacketSleeve: jacketSleeve ?? this.jacketSleeve,
      jacketLength: jacketLength ?? this.jacketLength,
      shirtQuickSize: shirtQuickSize ?? this.shirtQuickSize,
      neck: neck ?? this.neck,
      shirtChest: shirtChest ?? this.shirtChest,
      shirtSleeve: shirtSleeve ?? this.shirtSleeve,
      pantsQuickSize: pantsQuickSize ?? this.pantsQuickSize,
      waist: waist ?? this.waist,
      hip: hip ?? this.hip,
      inseam: inseam ?? this.inseam,
      pantsLength: pantsLength ?? this.pantsLength,
    );
  }
}
