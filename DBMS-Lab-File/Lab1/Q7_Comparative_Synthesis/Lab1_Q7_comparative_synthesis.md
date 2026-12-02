# Lab 1 Q7: Comparative Synthesis with Metrics

| Metric | Hierarchical | Network | Relational | ER / EER (Design) | Object-Oriented |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Data Redundancy** | High (duplicates M:N children) | Low (junction records) | Low (3NF normalized tables) | N/A (conceptual design) | Low (encapsulated objects) |
| **M:N Handling** | Not supported natively | Native via dual-set member | Native via associative table | Native via M:N diamond | Native via association class |
| **Query Complexity** | Complex (tree traversal) | Complex (set navigation) | Simple (declarative JOINs) | Simple (maps to SQL) | Moderate (method/index lookup) |
| **Structural Flexibility** | Rigid (strict parent-child) | Moderate (predefined sets) | Flexible (new table + FK) | Flexible (add entity/rel) | Flexible (class composition) |
| **Schema Change Impact** | Medium (tree restructuring) | Medium (set pointer updates) | Low (`ALTER TABLE`) | Low (re-map to DDL) | Low (add class attribute) |
| **Constraint Enforcement** | Weak (parent-child only) | Moderate (set membership) | Strong (PK, FK, UNIQUE, CHECK) | Strong conceptually | Enforced via private methods |
| **Industry Tool Support** | Legacy/Rare (IBM IMS) | Niche (IDMS/CODASYL) | Mainstream (MySQL, PostgreSQL) | Design tools (Workbench) | ORM / App layer |

**Recommendation:** The **Relational Model** is most practical for library deployment due to native M:N resolution without duplication, simple declarative `JOIN` queries, and strict DBMS-enforced PK/FK/CHECK integrity.
