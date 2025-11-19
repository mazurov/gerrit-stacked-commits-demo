# Step 1: Split the Big Commit into Stacked Commits

## Goal
Split the large monolithic commit into 5 smaller, logical commits that form a stack on master branch.

---

## Understanding Stacked Commits

A **commit stack** is a series of commits where each builds on the previous one:

```
Commit 5: Add sorting          ← depends on Commit 4
    ↓
Commit 4: Add stock filter     ← depends on Commit 3
    ↓
Commit 3: Add price filter     ← depends on Commit 2
    ↓
Commit 2: Add category filter  ← depends on Commit 1
    ↓
Commit 1: Basic API            ← base commit
```

---

## The 5 Commits to Create

### Commit 1: Basic Product API

**Changes:**
- Basic Express setup
- Load products from JSON
- Simple GET `/products` endpoint (returns all products)
- GET `/products/:id` endpoint
- GET `/categories` endpoint

**Commit message:**
```
Add basic product listing API
```

---

### Commit 2: Add Category Filter

**Changes to add (on top of Commit 1):**

```javascript
// Filter by category (single category)
if (req.query.category) {
  result = result.filter(p => p.category === req.query.category);
}
```

**Commit message:**
```
Add category filter to products API
```

---

### Commit 3: Add Price Range Filter

**Changes to add (on top of Commit 2):**

```javascript
// Filter by price range
if (req.query.minPrice) {
  result = result.filter(p => p.price >= parseFloat(req.query.minPrice));
}
if (req.query.maxPrice) {
  result = result.filter(p => p.price <= parseFloat(req.query.maxPrice));
}
```

**Commit message:**
```
Add price range filtering
```

---

### Commit 4: Add Stock Filter

**Changes to add (on top of Commit 3):**

```javascript
// Filter by stock availability
if (req.query.inStock !== undefined) {
  const inStock = req.query.inStock === 'true';
  result = result.filter(p => p.inStock === inStock);
}
```

**Commit message:**
```
Add stock availability filter
```

---

### Commit 5: Add Sorting

**Changes to add (on top of Commit 4):**

```javascript
// Sort by price or name
if (req.query.sort === 'price-asc') {
  result.sort((a, b) => a.price - b.price);
} else if (req.query.sort === 'price-desc') {
  result.sort((a, b) => b.price - a.price);
}
```

**Commit message:**
```
Add sorting functionality
```

---

## Verify the Split

After creating the 5 commits:

```bash
git log --oneline
```

Should show:
```
abc1234 Add sorting functionality
def5678 Add stock availability filter
ghi9012 Add price range filtering
jkl3456 Add category filter to products API
mno7890 Add basic product listing API
```

---

## What's Next

In **STEP 2**, you'll push these stacked commits to Gerrit as a chain of changes.

**Ready?** Move on to [STEP-2-PUSH-TO-GERRIT.md](STEP-2-PUSH-TO-GERRIT.md)
