use social_media_db;

db.users.insertMany([
    { _id: 2, name: "Diya", email: "diya@example.com", joinedDate: new Date("2026-01-15") },
    { _id: 3, name: "Kabir", email: "kabir@example.com", joinedDate: new Date("2026-01-20") },
    { _id: 4, name: "Meera", email: "meera@example.com", joinedDate: new Date("2026-02-05") },
    { _id: 5, name: "Sara", email: "sara@example.com", joinedDate: new Date("2026-02-12") },
    { _id: 6, name: "Aman", email: "aman@example.com", joinedDate: new Date("2026-02-18") }
]);

db.posts.insertMany([
    { _id: 102, userId: 2, content: "Second post", createdAt: new Date("2026-03-01"), likeCount: 2 },
    { _id: 103, userId: 3, content: "Third post", createdAt: new Date("2026-03-02"), likeCount: 2 },
    { _id: 104, userId: 3, content: "Fourth post", createdAt: new Date("2026-03-03"), likeCount: 3 },
    { _id: 105, userId: 4, content: "Fifth post", createdAt: new Date("2026-03-04"), likeCount: 1 },
    { _id: 106, userId: 5, content: "Sixth post", createdAt: new Date("2026-03-05"), likeCount: 1 },
    { _id: 107, userId: 6, content: "Seventh post", createdAt: new Date("2026-03-06"), likeCount: 1 },
    { _id: 108, userId: 1, content: "Eighth post", createdAt: new Date("2026-03-07"), likeCount: 3 },
    { _id: 109, userId: 2, content: "Zero comment post", createdAt: new Date("2026-03-08"), likeCount: 0 },
    { _id: 110, userId: 3, content: "Tenth post", createdAt: new Date("2026-03-09"), likeCount: 1 }
]);

printjson(db.posts.find({ userId: 1 }).toArray());
db.posts.updateOne({ _id: 101 }, { $set: { content: "Updated first post!" } });
db.comments.deleteOne({ _id: 201 });
