use social_media_db;

printjson(db.posts.aggregate([
    { $match: { likeCount: { $gte: 0 } } },
    { $lookup: { from: "users", localField: "userId", foreignField: "_id", as: "author" } },
    { $unwind: "$author" },
    { $project: { _id: 1, content: 1, likeCount: 1, authorName: "$author.name" } },
    { $sort: { likeCount: -1 } }
]).toArray());

printjson(db.posts.aggregate([
    { $match: { userId: { $ne: null } } },
    { $group: { _id: "$userId", totalPosts: { $sum: 1 } } },
    { $sort: { totalPosts: -1 } }
]).toArray());

printjson(db.comments.aggregate([
    { $group: { _id: "$postId", commentCount: { $sum: 1 } } },
    { $group: { _id: null, avgComments: { $avg: "$commentCount" } } }
]).toArray());
