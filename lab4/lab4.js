// ============================================================================
// Lab 4: NoSQL Database Design & Operations (MongoDB)
// Name: Ajitesh Singh Gusain
// Roll Number: 2501630014
// Course: B.Tech CSE (Robotics and AI)
// ============================================================================

// Switch to the social media database
use social_media_db;

// Clean slate for reproducible execution
db.users.drop();
db.posts.drop();
db.comments.drop();
db.likes.drop();

// ============================================================================
// Q1. Collections & Schema Design
// ============================================================================
// Justifications (One-line each):
// - Posts: userId is referenced rather than embedded because users create many posts over time, and referencing avoids duplicating profile data and simplifies global profile updates.
// - Comments: userId is referenced rather than embedded because high-frequency comment threads would bloat document size and cause update anomalies if user details change.

db.createCollection("users");
db.createCollection("posts");
db.createCollection("comments");
db.createCollection("likes");

// Insert one sample document into each collection
db.users.insertOne({
    id: "U1",
    name: "Ajitesh Singh Gusain",
    email: "ajitesh@example.com",
    joinedDate: new Date("2026-01-10T09:00:00Z")
});

db.posts.insertOne({
    id: "P1",
    userId: "U1",
    content: "Initializing Lab 4 MongoDB Social Media Schema!",
    createdAt: new Date("2026-02-01T10:00:00Z"),
    likeCount: 1
});

db.comments.insertOne({
    id: "C1",
    postId: "P1",
    userId: "U1",
    commentText: "First sample comment confirming structure.",
    createdAt: new Date("2026-02-01T10:05:00Z")
});

db.likes.insertOne({
    id: "L1",
    postId: "P1",
    userId: "U1",
    likedAt: new Date("2026-02-01T10:06:00Z")
});

// Display sample documents with find() to confirm structure
print("--- Q1: Sample Documents Verification ---");
printjson(db.users.find().toArray());
printjson(db.posts.find().toArray());
printjson(db.comments.find().toArray());
printjson(db.likes.find().toArray());


// ============================================================================
// Q2. Data Population & CRUD Operations
// ============================================================================
// Insert 5 additional users (total = 6 users)
db.users.insertMany([
    { id: "U2", name: "Rohan Sharma", email: "rohan@example.com", joinedDate: new Date("2026-01-12T11:30:00Z") },
    { id: "U3", name: "Priya Verma", email: "priya@example.com", joinedDate: new Date("2026-01-15T14:20:00Z") },
    { id: "U4", name: "Kabir Mehta", email: "kabir@example.com", joinedDate: new Date("2026-01-18T08:45:00Z") },
    { id: "U5", name: "Ananya Nair", email: "ananya@example.com", joinedDate: new Date("2026-01-20T16:10:00Z") },
    { id: "U6", name: "Vikram Rao", email: "vikram@example.com", joinedDate: new Date("2026-01-25T19:00:00Z") }
]);

// Insert 9 additional posts (total = 10 posts across different users; P10 has 0 comments)
db.posts.insertMany([
    { id: "P2", userId: "U1", content: "Building autonomous navigation stacks in ROS2.", createdAt: new Date("2026-02-02T12:00:00Z"), likeCount: 4 },
    { id: "P3", userId: "U1", content: "Document vs Relational modeling trade-offs.", createdAt: new Date("2026-02-03T15:30:00Z"), likeCount: 3 },
    { id: "P4", userId: "U2", content: "Morning coffee and algorithm optimization.", createdAt: new Date("2026-02-04T08:15:00Z"), likeCount: 2 },
    { id: "P5", userId: "U2", content: "Deploying microservices on Kubernetes.", createdAt: new Date("2026-02-05T17:45:00Z"), likeCount: 3 },
    { id: "P6", userId: "U3", content: "Training computer vision models for edge devices.", createdAt: new Date("2026-02-06T11:10:00Z"), likeCount: 2 },
    { id: "P7", userId: "U3", content: "Weekend hackathon prep checklist.", createdAt: new Date("2026-02-07T14:00:00Z"), likeCount: 1 },
    { id: "P8", userId: "U4", content: "Exploring MongoDB aggregation pipelines.", createdAt: new Date("2026-02-08T09:50:00Z"), likeCount: 2 },
    { id: "P9", userId: "U5", content: "Kinematics simulation results look promising.", createdAt: new Date("2026-02-09T18:20:00Z"), likeCount: 1 },
    { id: "P10", userId: "U6", content: "Quiet post with zero comments yet.", createdAt: new Date("2026-02-10T20:00:00Z"), likeCount: 1 }
]);

// Insert 14 additional comments (total = 15 comments; P10 intentionally left with 0 comments)
db.comments.insertMany([
    { id: "C2", postId: "P1", userId: "U2", commentText: "Clean schema design!", createdAt: new Date("2026-02-01T11:00:00Z") },
    { id: "C3", postId: "P2", userId: "U3", commentText: "Are you using Nav2 for path planning?", createdAt: new Date("2026-02-02T12:30:00Z") },
    { id: "C4", postId: "P2", userId: "U4", commentText: "Awesome robotics update.", createdAt: new Date("2026-02-02T13:00:00Z") },
    { id: "C5", postId: "P2", userId: "U5", commentText: "Share the GitHub repo link!", createdAt: new Date("2026-02-02T14:10:00Z") },
    { id: "C6", postId: "P3", userId: "U2", commentText: "Referencing works great here.", createdAt: new Date("2026-02-03T16:00:00Z") },
    { id: "C7", postId: "P3", userId: "U6", commentText: "Very clear explanation.", createdAt: new Date("2026-02-03T17:00:00Z") },
    { id: "C8", postId: "P4", userId: "U1", commentText: "Dynamic programming always wins.", createdAt: new Date("2026-02-04T09:00:00Z") },
    { id: "C9", postId: "P5", userId: "U3", commentText: "Watch out for pod memory limits.", createdAt: new Date("2026-02-05T18:00:00Z") },
    { id: "C10", postId: "P5", userId: "U4", commentText: "Helpful tips!", createdAt: new Date("2026-02-05T18:30:00Z") },
    { id: "C11", postId: "P6", userId: "U1", commentText: "Quantization speeds up inference significantly.", createdAt: new Date("2026-02-06T12:00:00Z") },
    { id: "C12", postId: "P6", userId: "U5", commentText: "Which backbone are you using?", createdAt: new Date("2026-02-06T12:45:00Z") },
    { id: "C13", postId: "P7", userId: "U2", commentText: "Good luck at the hackathon!", createdAt: new Date("2026-02-07T15:00:00Z") },
    { id: "C14", postId: "P8", userId: "U6", commentText: "$lookup makes joins straightforward.", createdAt: new Date("2026-02-08T10:30:00Z") },
    { id: "C15", postId: "P9", userId: "U1", commentText: "Inverse kinematics converged fast.", createdAt: new Date("2026-02-09T19:00:00Z") }
]);

// Insert 19 additional likes (total = 20 likes across posts and users)
db.likes.insertMany([
    { id: "L2", postId: "P2", userId: "U2", likedAt: new Date("2026-02-02T12:05:00Z") },
    { id: "L3", postId: "P2", userId: "U3", likedAt: new Date("2026-02-02T12:10:00Z") },
    { id: "L4", postId: "P2", userId: "U4", likedAt: new Date("2026-02-02T12:15:00Z") },
    { id: "L5", postId: "P2", userId: "U5", likedAt: new Date("2026-02-02T12:20:00Z") },
    { id: "L6", postId: "P3", userId: "U2", likedAt: new Date("2026-02-03T15:40:00Z") },
    { id: "L7", postId: "P3", userId: "U4", likedAt: new Date("2026-02-03T15:45:00Z") },
    { id: "L8", postId: "P3", userId: "U6", likedAt: new Date("2026-02-03T15:50:00Z") },
    { id: "L9", postId: "P4", userId: "U1", likedAt: new Date("2026-02-04T08:30:00Z") },
    { id: "L10", postId: "P4", userId: "U3", likedAt: new Date("2026-02-04T08:35:00Z") },
    { id: "L11", postId: "P5", userId: "U1", likedAt: new Date("2026-02-05T17:50:00Z") },
    { id: "L12", postId: "P5", userId: "U3", likedAt: new Date("2026-02-05T17:55:00Z") },
    { id: "L13", postId: "P5", userId: "U4", likedAt: new Date("2026-02-05T18:00:00Z") },
    { id: "L14", postId: "P6", userId: "U1", likedAt: new Date("2026-02-06T11:20:00Z") },
    { id: "L15", postId: "P6", userId: "U5", likedAt: new Date("2026-02-06T11:25:00Z") },
    { id: "L16", postId: "P7", userId: "U2", likedAt: new Date("2026-02-07T14:10:00Z") },
    { id: "L17", postId: "P8", userId: "U1", likedAt: new Date("2026-02-08T10:00:00Z") },
    { id: "L18", postId: "P8", userId: "U6", likedAt: new Date("2026-02-08T10:05:00Z") },
    { id: "L19", postId: "P9", userId: "U1", likedAt: new Date("2026-02-09T18:30:00Z") },
    { id: "L20", postId: "P10", userId: "U2", likedAt: new Date("2026-02-10T20:05:00Z") }
]);

// (a) find() with a filter: retrieve all posts created by user U1
print("--- Q2(a): Posts by user U1 ---");
printjson(db.posts.find({ userId: "U1" }).toArray());

// (b) updateOne() to edit a post's content and display updated collection state
db.posts.updateOne(
    { id: "P1" },
    { $set: { content: "Initializing Lab 4 MongoDB Social Media Schema (Updated)!" } }
);
print("--- Q2(b): Posts collection after updateOne() on P1 ---");
printjson(db.posts.find({ id: "P1" }).toArray());

// (c) deleteOne() to remove one comment (C15) and display updated collection state
db.comments.deleteOne({ id: "C15" });
print("--- Q2(c): Comments collection after deleteOne() on C15 (Count: " + db.comments.countDocuments() + ") ---");
printjson(db.comments.find().toArray());


// ============================================================================
// Q3. Aggregation Pipelines
// ============================================================================

// (a) Total likes per post, sorted descending, joined with users via $lookup to show author name
print("--- Q3(a): Total Likes per Post (with Author Name via $lookup) ---");
printjson(db.posts.aggregate([
    { $match: { likeCount: { $gte: 1 } } },
    {
        $lookup: {
            from: "likes",
            localField: "id",
            foreignField: "postId",
            as: "likeRecords"
        }
    },
    {
        $lookup: {
            from: "users",
            localField: "userId",
            foreignField: "id",
            as: "author"
        }
    },
    { $unwind: "$author" },
    {
        $group: {
            _id: "$id",
            authorName: { $first: "$author.name" },
            content: { $first: "$content" },
            totalLikes: { $sum: { $size: "$likeRecords" } }
        }
    },
    { $sort: { totalLikes: -1, _id: 1 } }
]).toArray());

// (b) Total posts per user
print("--- Q3(b): Total Posts per User ---");
printjson(db.posts.aggregate([
    { $match: { userId: { $ne: null } } },
    {
        $group: {
            _id: "$userId",
            totalPosts: { $sum: 1 }
        }
    },
    { $sort: { totalPosts: -1, _id: 1 } }
]).toArray());

// (c) Average number of comments per post across the whole posts collection
print("--- Q3(c): Average Number of Comments per Post ---");
printjson(db.posts.aggregate([
    { $match: {} },
    {
        $lookup: {
            from: "comments",
            localField: "id",
            foreignField: "postId",
            as: "postComments"
        }
    },
    {
        $project: {
            postId: "$id",
            commentCount: { $size: "$postComments" }
        }
    },
    {
        $group: {
            _id: null,
            averageCommentsPerPost: { $avg: "$commentCount" },
            totalPostsEvaluated: { $sum: 1 }
        }
    },
    { $sort: { averageCommentsPerPost: -1 } }
]).toArray());


// ============================================================================
// Q4. Indexing & Performance Comparison (explain("executionStats"))
// ============================================================================

// Re-run Q3(b) filtered/grouped on posts.userId BEFORE creating index
print("--- Q4: Explain BEFORE Index on posts.userId ---");
const explainBefore = db.posts.explain("executionStats").aggregate([
    { $match: { userId: "U1" } },
    { $group: { _id: "$userId", totalPosts: { $sum: 1 } } },
    { $sort: { totalPosts: -1 } }
]);
printjson(explainBefore.stages[0].$cursor.executionStats);

// Create single-field index on posts.userId
db.posts.createIndex({ userId: 1 }, { name: "idx_posts_userId" });

// Create compound index on comments covering postId and createdAt
db.comments.createIndex({ postId: 1, createdAt: -1 }, { name: "idx_comments_postId_createdAt" });

// Re-run the exact same Q3(b) query AFTER creating the index
print("--- Q4: Explain AFTER Index on posts.userId ---");
const explainAfter = db.posts.explain("executionStats").aggregate([
    { $match: { userId: "U1" } },
    { $group: { _id: "$userId", totalPosts: { $sum: 1 } } },
    { $sort: { totalPosts: -1 } }
]);
printjson(explainAfter.stages[0].$cursor.executionStats);