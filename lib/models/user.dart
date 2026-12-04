class User {
  const User({required this.id, required this.name, required this.email});

  final String id;
  final String name;
  final String email;

  String get initials {
    final nameParts = name.trim().split(RegExp(r'\s+'));
    if (nameParts.isEmpty || nameParts.first.isEmpty) {
      return '';
    }

    final firstInitial = nameParts.first[0];
    final lastInitial = nameParts.length > 1 ? nameParts.last[0] : '';
    return '$firstInitial$lastInitial'.toUpperCase();
  }
}
