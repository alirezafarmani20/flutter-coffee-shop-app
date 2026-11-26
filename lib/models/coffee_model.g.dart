// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coffee_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class CoffeeModelAdapter extends TypeAdapter<CoffeeModel> {
  @override
  final typeId = 0;

  @override
  CoffeeModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CoffeeModel(
      image: fields[0] as String,
      title: fields[1] as String,
      rate: fields[2] as String,
      description: fields[3] as String,
      size: fields[4] as CoffeeSize,
      price: fields[5] as String,
      categories: (fields[6] as List).cast<CategoryModel>(),
    );
  }

  @override
  void write(BinaryWriter writer, CoffeeModel obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.image)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.rate)
      ..writeByte(3)
      ..write(obj.description)
      ..writeByte(4)
      ..write(obj.size)
      ..writeByte(5)
      ..write(obj.price)
      ..writeByte(6)
      ..write(obj.categories);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CoffeeModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class CoffeeSizeAdapter extends TypeAdapter<CoffeeSize> {
  @override
  final typeId = 2;

  @override
  CoffeeSize read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return CoffeeSize.small;
      case 1:
        return CoffeeSize.medium;
      case 2:
        return CoffeeSize.large;
      default:
        return CoffeeSize.small;
    }
  }

  @override
  void write(BinaryWriter writer, CoffeeSize obj) {
    switch (obj) {
      case CoffeeSize.small:
        writer.writeByte(0);
      case CoffeeSize.medium:
        writer.writeByte(1);
      case CoffeeSize.large:
        writer.writeByte(2);
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CoffeeSizeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
