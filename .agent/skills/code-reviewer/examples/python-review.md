# Example: Python Code Review

**Input Code**:
```python
def get_users(ids):
    results = []
    for id in ids:
        user = db.query(f"SELECT * FROM users WHERE id = {id}") # Potential injection
        results.append(user)
    return results
```

---

## Review Summary
The function is functional but contains a critical security vulnerability and performance bottlenecks.

## Key Findings

### Critical: SQL Injection
- **Issue**: Using f-strings to build queries with user input is dangerous.
- **Solution**: Use parameterized queries.

### Major: Performance (N+1 Query Problem)
- **Issue**: querying the database in a loop is slow.
- **Solution**: Use an `IN` clause to fetch all users in a single query.

## Improved Code
```python
def get_users(user_ids: list[int]) -> list[dict]:
    """
    Fetches multiple users in a single efficient, secure query.
    """
    if not user_ids:
        return []
    
    # Use parameterized query and the 'IN' operator
    placeholders = ', '.join(['?'] * len(user_ids))
    query = f"SELECT * FROM users WHERE id IN ({placeholders})"
    
    return db.query(query, user_ids)
```
