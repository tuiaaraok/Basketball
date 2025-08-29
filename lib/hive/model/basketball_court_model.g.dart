// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'basketball_court_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class BasketballCourtModelAdapter extends TypeAdapter<BasketballCourtModel> {
  @override
  final int typeId = 1;

  @override
  BasketballCourtModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return BasketballCourtModel(
      nameOfTheBasketballCourt: fields[0] as String,
      locationOfTheBasketballCourt: fields[1] as String,
      sizeOfBasketballCourt: fields[2] as String,
      basketballCourtCovering: fields[3] as String,
      pricePerHour: fields[4] as String,
      lighting: fields[5] as String,
      images: (fields[6] as List).cast<Uint8List>(),
    );
  }

  @override
  void write(BinaryWriter writer, BasketballCourtModel obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.nameOfTheBasketballCourt)
      ..writeByte(1)
      ..write(obj.locationOfTheBasketballCourt)
      ..writeByte(2)
      ..write(obj.sizeOfBasketballCourt)
      ..writeByte(3)
      ..write(obj.basketballCourtCovering)
      ..writeByte(4)
      ..write(obj.pricePerHour)
      ..writeByte(5)
      ..write(obj.lighting)
      ..writeByte(6)
      ..write(obj.images);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BasketballCourtModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
