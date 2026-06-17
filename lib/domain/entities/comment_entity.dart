import 'package:equatable/equatable.dart';

class CommentEntity extends Equatable {
  final String id;
  final String postId;
  final String authorId;
  final String authorName;
  final String? authorAvatarUrl;
  final String text;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int likesCount;

  const CommentEntity({
    required this.id,
    required this.postId,
    required this.authorId,
    required this.authorName,
    this.authorAvatarUrl,
    required this.text,
    required this.createdAt,
    required this.updatedAt,
    this.likesCount = 0,
  });

  @override
  List<Object?> get props => [
    id,
    postId,
    authorId,
    authorName,
    authorAvatarUrl,
    text,
    createdAt,
    updatedAt,
    likesCount,
  ];
}
