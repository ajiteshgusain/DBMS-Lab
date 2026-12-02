use social_media_db;

printjson(db.posts.find({ userId: 3 }).explain("executionStats").executionStats);
db.posts.createIndex({ userId: 1 });
db.comments.createIndex({ postId: 1, createdAt: -1 });
printjson(db.posts.find({ userId: 3 }).explain("executionStats").executionStats);
