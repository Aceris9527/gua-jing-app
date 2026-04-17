class HexagramDefinition {
  const HexagramDefinition({
    required this.code,
    required this.name,
    required this.palace,
  });

  final String code;
  final String name;
  final String palace;

  factory HexagramDefinition.fromJson(Map<String, dynamic> json) {
    return HexagramDefinition(
      code: json['code'] as String,
      name: json['name'] as String,
      palace: json['palace'] as String,
    );
  }
}
