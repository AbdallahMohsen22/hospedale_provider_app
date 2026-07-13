// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserModelAdapter extends TypeAdapter<UserModel> {
  @override
  final int typeId = 1;

  @override
  UserModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserModel(
      id: fields[0] as int,
      name: fields[2] as String,
      email: fields[3] as String,
      createdAt: fields[17] as String,
      updatedAt: fields[18] as String,
      phone: fields[4] as String?,
      address: fields[5] as String?,
      avatar: fields[6] as String?,
      emailVerifiedAt: fields[7] as String?,
      otp: fields[8] as String?,
      fcmDeviceToken: fields[9] as String?,
      status: fields[10] as String?,
      createdBy: fields[11] as int?,
      updatedBy: fields[12] as int?,
      loginCount: fields[13] as int?,
      logoutCount: fields[14] as int?,
      lastLoginDate: fields[15] as String?,
      lastLogoutDate: fields[16] as String?,
      role: fields[1] as String?,
      bio: fields[19] as String?,
      dateOfBirth: fields[20] as String?,
      gender: fields[21] as String?,
      bloodType: fields[22] as String?,
      chronicConditions: fields[23] as String?,
      lastLoginAt: fields[24] as String?,
      idNumber: fields[25] as String?,
      identityStatus: fields[26] as String?,
      identityDocument: fields[27] as String?,
      identityRejectionReason: fields[28] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, UserModel obj) {
    writer
      ..writeByte(29)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.role)
      ..writeByte(2)
      ..write(obj.name)
      ..writeByte(3)
      ..write(obj.email)
      ..writeByte(4)
      ..write(obj.phone)
      ..writeByte(5)
      ..write(obj.address)
      ..writeByte(6)
      ..write(obj.avatar)
      ..writeByte(7)
      ..write(obj.emailVerifiedAt)
      ..writeByte(8)
      ..write(obj.otp)
      ..writeByte(9)
      ..write(obj.fcmDeviceToken)
      ..writeByte(10)
      ..write(obj.status)
      ..writeByte(11)
      ..write(obj.createdBy)
      ..writeByte(12)
      ..write(obj.updatedBy)
      ..writeByte(13)
      ..write(obj.loginCount)
      ..writeByte(14)
      ..write(obj.logoutCount)
      ..writeByte(15)
      ..write(obj.lastLoginDate)
      ..writeByte(16)
      ..write(obj.lastLogoutDate)
      ..writeByte(17)
      ..write(obj.createdAt)
      ..writeByte(18)
      ..write(obj.updatedAt)
      ..writeByte(19)
      ..write(obj.bio)
      ..writeByte(20)
      ..write(obj.dateOfBirth)
      ..writeByte(21)
      ..write(obj.gender)
      ..writeByte(22)
      ..write(obj.bloodType)
      ..writeByte(23)
      ..write(obj.chronicConditions)
      ..writeByte(24)
      ..write(obj.lastLoginAt)
      ..writeByte(25)
      ..write(obj.idNumber)
      ..writeByte(26)
      ..write(obj.identityStatus)
      ..writeByte(27)
      ..write(obj.identityDocument)
      ..writeByte(28)
      ..write(obj.identityRejectionReason);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
