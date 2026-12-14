import 'package:flutter_test/flutter_test.dart';
import 'package:post_reader/post.dart';

void main() {
  test('Post.fromJson / toJson round trip', () {
    final post = Post.fromJson({
      'userId': 1,
      'id': 7,
      'title': 'Title',
      'body': 'Body',
    });
    expect(post.id, 7);
    expect(post.title, 'Title');
    expect(post.toJson(), {'userId': 1, 'title': 'Title', 'body': 'Body'});
  });

  test('new Post has no id', () {
    const post = Post(userId: 1, title: 't', body: 'b');
    expect(post.id, isNull);
  });
}
