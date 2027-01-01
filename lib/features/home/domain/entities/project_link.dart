/// A page of this project on GitHub.
enum ProjectLink {
  repository('https://github.com/Santanu-002/meal_mark'),
  newIssue('https://github.com/Santanu-002/meal_mark/issues/new');

  const ProjectLink(this.url);

  final String url;
}
