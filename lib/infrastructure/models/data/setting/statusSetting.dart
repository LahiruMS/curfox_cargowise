class StatusSetting {
  final int id;
  final String key;
  final bool isActive;

  StatusSetting({
    required this.id,
    required this.key,
    required this.isActive,
  });

  factory StatusSetting.fromJson(Map<String, dynamic> json) {
    print('status_setting///////////: $json');
    return StatusSetting(
      id: json['id'],
      key: json['key'],
      isActive: json['is_active'] is bool
          ? json['is_active']
          : json['is_active'] == 1, // handles true/false or 0/1
    );
  }
}
