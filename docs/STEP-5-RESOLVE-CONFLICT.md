# Step 5: Resolve Conflict and Complete the Stack

## Goal
Resolve the conflict in Commit 5 (sorting) and push the complete updated stack to Gerrit.

---

## Understanding the Conflict

### The Conflict Looks Like This:

```javascript
<<<<<<< HEAD
// Filter by category
if (req.query.category) {
  result = result.filter(p => p.category === req.query.category);
}
=======
// Filter by category (multiple categories supported)
if (req.query.category) {
  const categories = req.query.category.split(',');
  result = result.filter(p => categories.includes(p.category));
}
>>>>>>> updated
```

---

## Resolution

Keep the **new multi-category code**:

```javascript
// Filter by category (multiple categories supported)
if (req.query.category) {
  const categories = req.query.category.split(',');
  result = result.filter(p => categories.includes(p.category));
}

// ... rest of sorting code stays the same
if (req.query.sort === 'price-asc') {
  result.sort((a, b) => a.price - b.price);
} else if (req.query.sort === 'price-desc') {
  result.sort((a, b) => b.price - a.price);
}
```

---

## Mark Conflict as Resolved

Using your tool:
1. Save the resolved file
2. Mark conflict as resolved / Continue rebase

---

## Verify the Resolution

### 1. Run Tests

```bash
npm test
```

All tests should pass.

### 2. Test Combined Features

```bash
# Multiple categories with sorting
curl "http://localhost:3000/products?category=electronics,furniture&sort=price-asc"
```

Should return electronics and furniture products sorted by price.

---

## Push Updated Stack to Gerrit

```bash
git push gerrit HEAD:refs/for/master
```

This creates new patch sets for all updated commits:
- **Change #12342** - Patch Set 2 (multi-category support)
- **Change #12343** - Patch Set 2 (rebased)
- **Change #12344** - Patch Set 2 (rebased)
- **Change #12345** - Patch Set 2 (conflict resolved)

---

## Final Status in Gerrit

| Change | Status | Description |
|--------|--------|-------------|
| #12341 | ✅ Ready | Basic API |
| #12342 | 🔄 Updated | Multi-category filter |
| #12343 | 🔄 Rebased | Price filter |
| #12344 | 🔄 Rebased | Stock filter |
| #12345 | 🔄 Resolved | Sorting with multi-category |

---

## Merge the Stack

In Gerrit UI:
1. Open Change #12345 (top of stack)
2. Click **Submit**
3. All changes merge in order to master

---

## Demo Complete!

You've successfully demonstrated:

1. ✅ Creating stacked commits on master
2. ✅ Pushing to Gerrit as a change chain
3. ✅ Receiving code review feedback
4. ✅ Modifying a middle commit
5. ✅ Resolving conflicts in dependent commits
6. ✅ Pushing updated patch sets
7. ✅ Merging the complete stack

---

## Key Takeaways

- **Stacked commits** make code review easier
- **Gerrit change chains** track dependencies automatically
- **Tools with auto-rebase** simplify modifying middle commits
- **Conflicts are normal** when changing base commits
- **Patch sets** allow iterative improvement based on feedback
