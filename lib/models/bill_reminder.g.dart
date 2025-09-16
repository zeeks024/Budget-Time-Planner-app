// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bill_reminder.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class BillReminderAdapter extends TypeAdapter<BillReminder> {
  @override
  final int typeId = 24;

  @override
  BillReminder read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return BillReminder(
      id: fields[0] as String?,
      title: fields[1] as String,
      description: fields[2] as String,
      amount: fields[3] as double,
      category: fields[4] as BillCategory,
      dueDate: fields[5] as DateTime,
      frequency: fields[6] as BillFrequency,
      isRecurring: fields[7] as bool,
      isPaid: fields[8] as bool,
      paidDate: fields[9] as DateTime?,
      reminderDaysBefore: fields[10] as int,
      notificationEnabled: fields[11] as bool,
      createdAt: fields[12] as DateTime?,
      updatedAt: fields[13] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, BillReminder obj) {
    writer
      ..writeByte(14)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(3)
      ..write(obj.amount)
      ..writeByte(4)
      ..write(obj.category)
      ..writeByte(5)
      ..write(obj.dueDate)
      ..writeByte(6)
      ..write(obj.frequency)
      ..writeByte(7)
      ..write(obj.isRecurring)
      ..writeByte(8)
      ..write(obj.isPaid)
      ..writeByte(9)
      ..write(obj.paidDate)
      ..writeByte(10)
      ..write(obj.reminderDaysBefore)
      ..writeByte(11)
      ..write(obj.notificationEnabled)
      ..writeByte(12)
      ..write(obj.createdAt)
      ..writeByte(13)
      ..write(obj.updatedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BillReminderAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class BillCategoryAdapter extends TypeAdapter<BillCategory> {
  @override
  final int typeId = 25;

  @override
  BillCategory read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return BillCategory.education;
      case 1:
        return BillCategory.housing;
      case 2:
        return BillCategory.utilities;
      case 3:
        return BillCategory.transportation;
      case 4:
        return BillCategory.subscription;
      case 5:
        return BillCategory.insurance;
      case 6:
        return BillCategory.other;
      default:
        return BillCategory.education;
    }
  }

  @override
  void write(BinaryWriter writer, BillCategory obj) {
    switch (obj) {
      case BillCategory.education:
        writer.writeByte(0);
        break;
      case BillCategory.housing:
        writer.writeByte(1);
        break;
      case BillCategory.utilities:
        writer.writeByte(2);
        break;
      case BillCategory.transportation:
        writer.writeByte(3);
        break;
      case BillCategory.subscription:
        writer.writeByte(4);
        break;
      case BillCategory.insurance:
        writer.writeByte(5);
        break;
      case BillCategory.other:
        writer.writeByte(6);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BillCategoryAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class BillFrequencyAdapter extends TypeAdapter<BillFrequency> {
  @override
  final int typeId = 26;

  @override
  BillFrequency read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return BillFrequency.weekly;
      case 1:
        return BillFrequency.monthly;
      case 2:
        return BillFrequency.quarterly;
      case 3:
        return BillFrequency.yearly;
      default:
        return BillFrequency.weekly;
    }
  }

  @override
  void write(BinaryWriter writer, BillFrequency obj) {
    switch (obj) {
      case BillFrequency.weekly:
        writer.writeByte(0);
        break;
      case BillFrequency.monthly:
        writer.writeByte(1);
        break;
      case BillFrequency.quarterly:
        writer.writeByte(2);
        break;
      case BillFrequency.yearly:
        writer.writeByte(3);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BillFrequencyAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
