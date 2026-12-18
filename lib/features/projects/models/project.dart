final class Project {
  const Project({
    required this.title,
    required this.category,
    required this.meta,
    required this.image,
    this.path,
    this.subtitle,
    this.number,
    this.mobileCategory,
    this.mobileMeta,
    this.mobileSubtitle,
  });
  final String title, category, meta, image;
  final String? path,
      subtitle,
      number,
      mobileCategory,
      mobileMeta,
      mobileSubtitle;
  bool get isFilm => number == null;
  bool matches(String filter) =>
      filter == 'ALL' || category.contains(filter) || meta.contains(filter);
}
