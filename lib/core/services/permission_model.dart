class Permission {
  final bool view;
  final bool edit;
  final bool export;

  const Permission({
    required this.view,
    required this.edit,
    required this.export,
  });

  factory Permission.none() {
    return const Permission(view: false, edit: false, export: false);
  }

  factory Permission.fromMap(Map<String, dynamic>? map) {
    if (map == null) return Permission.none();
    return Permission(
      view: map['view'] ?? false,
      edit: map['edit'] ?? false,
      export: map['export'] ?? false,
    );
  }
}
