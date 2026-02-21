class CrudPost {
  final int? id;
  final String title;
  final String body;

  CrudPost({
    this.id,
    required this.title,
    required this.body,
  });

  factory CrudPost.fromJson(Map<String, dynamic> json) {
    return CrudPost(
      id: json['id'] is int
          ? json['id']
          : int.tryParse(json['id'].toString()),
      title: json['title']?.toString() ?? '',
      body: json['body']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "title": title,
      "body": body,
    };
  }
}
