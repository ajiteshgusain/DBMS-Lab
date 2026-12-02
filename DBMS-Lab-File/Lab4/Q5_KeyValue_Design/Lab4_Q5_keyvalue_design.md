# Lab 4 Q5: Key-Value Store Layout (Redis)
- **Key Format:** `session:{userId}` (e.g., `session:3`) and `feed:{userId}:page:{n}` (e.g., `feed:3:page:1`)
- **Value Structure:** `{ "loggedInAt": "2026-12-02T10:00:00Z", "lastActivePostId": 109, "feedPostIds": [108, 104, 102] }`
- **Faster Scenario:** Fetching a user's paginated home feed in O(1) memory latency instead of running multi-collection MongoDB aggregations on every refresh.
- **Insufficient Scenario:** Ad-hoc analytical queries (e.g., average comments per post filtered by date range) cannot be served from pre-computed keys and require MongoDB aggregation pipelines.
