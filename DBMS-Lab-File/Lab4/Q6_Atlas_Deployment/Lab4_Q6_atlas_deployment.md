# Lab 4 Q6: MongoDB Atlas Deployment Architecture
- **Cluster Tier:** `M0` (Free Shared) for lab scale; `M10` (Dedicated) for production sharding support.
- **Shard Key:** `{ userId: 1, _id: 1 }` on `posts`.
- **Justification:** Based on Q3 access patterns (`posts per user` and per-user feeds filter heavily on `userId`), co-locating a user's posts avoids scatter-gather queries while `_id` ensures high cardinality.
- **Replica Set:** 3 members (1 Primary, 2 Secondaries) per shard for automatic failover and read scaling.
