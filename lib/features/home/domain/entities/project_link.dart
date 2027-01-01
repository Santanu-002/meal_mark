/// A page of this project on GitHub.
enum ProjectLink {
  repository('https://github.com/Santanu-002/meal_mark'),

  /// The list, because the form for a new one starts with GitHub's login page.
  issues('https://github.com/Santanu-002/meal_mark/issues');

  const ProjectLink(this.url);

  final String url;
}
