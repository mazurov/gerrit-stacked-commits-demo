# Step 4: Modify Middle Commit

## Goal
Modify Change #12342 (category filter) to support multiple categories, using a tool that automatically rebases dependent commits.

---

## The Change

Update the category filter to support multiple categories:

**Before:**
```javascript
if (req.query.category) {
  result = result.filter(p => p.category === req.query.category);
}
```

**After:**
```javascript
if (req.query.category) {
  const categories = req.query.category.split(',');
  result = result.filter(p => categories.includes(p.category));
}
```

---

## Using Your Tool

Use your preferred tool (e.g., GitButler, git-stack, or manual interactive rebase) to:

1. **Select the category filter commit** (Commit 2)
2. **Make the change** to support multiple categories
3. **Commit the change**

The tool should automatically:
- Update Commit 2
- Attempt to rebase all dependent commits (3, 4, 5)
- Show you any conflicts that need resolution

---

## Expected Result

After modifying the commit:

```
✅ Commit 1 (Basic API) - No change
✅ Commit 2 (Category Filter) - Updated successfully
✅ Commit 3 (Price Filter) - Rebased successfully
✅ Commit 4 (Stock Filter) - Rebased successfully
❌ Commit 5 (Sorting) - CONFLICT DETECTED
```

---

## Why the Conflict?

Commit 5 (sorting) has the **old single-category code**:

```javascript
// OLD CODE in Commit 5
if (req.query.category) {
  result = result.filter(p => p.category === req.query.category);
}
```

But Commit 2 now has **new multi-category code**:

```javascript
// NEW CODE in Commit 2
if (req.query.category) {
  const categories = req.query.category.split(',');
  result = result.filter(p => categories.includes(p.category));
}
```

Git doesn't know which version to keep in Commit 5!

---

## Test the Updated Filter

Before resolving the conflict, verify the category filter works:

```bash
# Single category (backward compatible)
curl "http://localhost:3000/products?category=electronics"

# Multiple categories - NEW!
curl "http://localhost:3000/products?category=electronics,furniture"
```

---

## What's Next

In **STEP 5**, you'll resolve the conflict in Commit 5 (sorting) and push the complete updated stack.

**Ready?** Move on to [STEP-5-RESOLVE-CONFLICT.md](STEP-5-RESOLVE-CONFLICT.md)
