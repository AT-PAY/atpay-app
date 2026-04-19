class UserEntity {
  final String id;
  final String phone;
  final String? name;
  final KycStatus kycStatus;
  const UserEntity({required this.id, required this.phone, this.name, required this.kycStatus});
}

enum KycStatus { UNVERIFIED, PENDING, VERIFIED, REJECTED }