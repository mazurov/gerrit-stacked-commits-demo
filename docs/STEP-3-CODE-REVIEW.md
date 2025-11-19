# Step 3: Code Review Feedback

## Goal
Simulate a realistic code review scenario where a colleague requests changes to the middle commit in your stack.

---

## The Review Scenario

Your colleague reviews your stacked changes and provides feedback:

### Approved Changes:
- **Change #12341** (Basic API) - "LGTM!"
- **Change #12343** (Price Filter) - "Clean implementation."
- **Change #12344** (Stock Filter) - "Works well."

### Feedback on Change #12342 (Category Filter):

**Reviewer Comment:**

```
The category filter currently only supports a single category.
Please update this to support multiple categories.

Example: ?category=electronics,furniture

Suggested approach:
  const categories = req.query.category.split(',');
  result = result.filter(p => categories.includes(p.category));
```

**Score:** Code-Review -1 (needs work)

---

## Understanding the Request

**Current implementation (single category):**
```javascript
if (req.query.category) {
  result = result.filter(p => p.category === req.query.category);
}
```

**Requested implementation (multiple categories):**
```javascript
if (req.query.category) {
  const categories = req.query.category.split(',');
  result = result.filter(p => categories.includes(p.category));
}
```

---

## The Impact

This change affects the commit stack:

```
Change #12345 (Sorting) ← ⚠️ WILL HAVE CONFLICT
    ↓
Change #12344 (Stock Filter) ← ✅ No conflict
    ↓
Change #12343 (Price Filter) ← ✅ No conflict
    ↓
Change #12342 (Category Filter) ← 🔧 NEEDS UPDATE
    ↓
Change #12341 (Basic API) ← ✅ Approved
```

**Why will there be a conflict?**

Change #12345 (Sorting) has the **old single-category logic**. When you update Change #12342 to use multi-category logic, Change #12345's code will conflict.

---

## What's Next

In **STEP 4**, you'll modify Change #12342 (the middle commit) to support multiple categories.

**Ready?** Move on to [STEP-4-MODIFY-COMMIT.md](STEP-4-MODIFY-COMMIT.md)
