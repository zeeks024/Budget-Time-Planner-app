// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TransactionAdapter extends TypeAdapter<Transaction> {
  @override
  final int typeId = 2;

  @override
  Transaction read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Transaction(
      id: fields[0] as String?,
      title: fields[1] as String,
      description: fields[2] as String,
      amount: fields[3] as double,
      type: fields[4] as TransactionType,
      category: fields[5] as TransactionCategory,
      date: fields[6] as DateTime,
      createdAt: fields[7] as DateTime?,
      updatedAt: fields[8] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, Transaction obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(3)
      ..write(obj.amount)
      ..writeByte(4)
      ..write(obj.type)
      ..writeByte(5)
      ..write(obj.category)
      ..writeByte(6)
      ..write(obj.date)
      ..writeByte(7)
      ..write(obj.createdAt)
      ..writeByte(8)
      ..write(obj.updatedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TransactionAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class TransactionTypeAdapter extends TypeAdapter<TransactionType> {
  @override
  final int typeId = 3;

  @override
  TransactionType read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return TransactionType.income;
      case 1:
        return TransactionType.expense;
      default:
        return TransactionType.income;
    }
  }

  @override
  void write(BinaryWriter writer, TransactionType obj) {
    switch (obj) {
      case TransactionType.income:
        writer.writeByte(0);
        break;
      case TransactionType.expense:
        writer.writeByte(1);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TransactionTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class TransactionCategoryAdapter extends TypeAdapter<TransactionCategory> {
  @override
  final int typeId = 4;

  @override
  TransactionCategory read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return TransactionCategory.salary;
      case 1:
        return TransactionCategory.freelance;
      case 2:
        return TransactionCategory.investment;
      case 3:
        return TransactionCategory.gift;
      case 4:
        return TransactionCategory.other;
      case 5:
        return TransactionCategory.food;
      case 6:
        return TransactionCategory.transportation;
      case 7:
        return TransactionCategory.entertainment;
      case 8:
        return TransactionCategory.shopping;
      case 9:
        return TransactionCategory.health;
      case 10:
        return TransactionCategory.education;
      case 11:
        return TransactionCategory.bills;
      case 12:
        return TransactionCategory.savings;
      default:
        return TransactionCategory.salary;
    }
  }

  @override
  void write(BinaryWriter writer, TransactionCategory obj) {
    switch (obj) {
      case TransactionCategory.salary:
        writer.writeByte(0);
        break;
      case TransactionCategory.freelance:
        writer.writeByte(1);
        break;
      case TransactionCategory.investment:
        writer.writeByte(2);
        break;
      case TransactionCategory.gift:
        writer.writeByte(3);
        break;
      case TransactionCategory.other:
        writer.writeByte(4);
        break;
      case TransactionCategory.food:
        writer.writeByte(5);
        break;
      case TransactionCategory.transportation:
        writer.writeByte(6);
        break;
      case TransactionCategory.entertainment:
        writer.writeByte(7);
        break;
      case TransactionCategory.shopping:
        writer.writeByte(8);
        break;
      case TransactionCategory.health:
        writer.writeByte(9);
        break;
      case TransactionCategory.education:
        writer.writeByte(10);
        break;
      case TransactionCategory.bills:
        writer.writeByte(11);
        break;
      case TransactionCategory.savings:
        writer.writeByte(12);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TransactionCategoryAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
