use social_media_db;
db.users.drop(); db.posts.drop(); db.comments.drop(); db.likes.drop();

// Justifications:
// posts.userId: Referenced — avoids duplicating user profile fields across unbounded posts and keeps profile updates O(1).
// comments.userId: Referenced — prevents document bloat across high-volume comments and ensures single-source identity lookup.

db.createCollection("users");
db.createCollection("posts");
db.createCollection("comments");
db.createCollection("likes");

db.users.insertOne({ _id: 1, name: "Aarav", email: "aarav@example.com", joinedDate: new Date("2026-01-10") });
db.posts.insertOne({ _id: 101, userId: 1, content: "First post!", createdAt: new Date("2026-02-01"), likeCount: 0 });
db.comments.insertOne({ _id: 201, postId: 101, userId: 1, commentText: "Nice!", createdAt: new Date("2026-02-01") });
db.likes.insertOne({ _id: 301, postId: 101, userId: 1, likedAt: new Date("2026-02-01") });

db.users.find();
db.posts.find();
db.comments.find();
db.likes.find();
