class FamilyMemberModel {

  FamilyMemberModel({
    required this.name,
    required this.relationship,
    required this.age,
    required this.image, this.detail,
  });
  final String name;
  final String relationship;
  final String age;
  final String? detail;
  final String image;
}
