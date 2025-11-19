# Step 2: Push Stacked Commits to Gerrit

## Goal
Push the 5 stacked commits to Gerrit as a chain of related changes.

---

## Understanding Gerrit Change Chains

In Gerrit, stacked commits create a **change chain** where:
- Each commit becomes a separate Gerrit change
- Changes are linked showing their dependencies
- Reviewers can review each change independently

```
Change 5: Add sorting           ← Review #12345
    ↓ (depends on)
Change 4: Add stock filter      ← Review #12344
    ↓ (depends on)
Change 3: Add price filter      ← Review #12343
    ↓ (depends on)
Change 2: Add category filter   ← Review #12342
    ↓ (depends on)
Change 1: Basic API             ← Review #12341
```

---

## Configure Gerrit Remote

### 1. Add Gerrit Remote

```bash
git remote add gerrit http://localhost:8080/product-api-demo
```

### 2. Install Commit-MSG Hook

```bash
curl -Lo .git/hooks/commit-msg http://localhost:8080/tools/hooks/commit-msg
chmod +x .git/hooks/commit-msg
```

### 3. Add Change-IDs to Commits

```bash
git rebase -i --root
# Keep all commits as "reword" to add Change-Id
```

---

## Push to Gerrit

```bash
git push gerrit HEAD:refs/for/master
```

This creates 5 separate Gerrit changes, all linked together.

---

## View Changes in Gerrit

1. Go to http://localhost:8080
2. Click **My** → **Changes** → **Outgoing Reviews**
3. See all 5 changes linked with "Depends on" / "Needed by"

---

## What's Next

In **STEP 3**, you'll simulate code review feedback on Change #12342 (category filter).

**Ready?** Move on to [STEP-3-CODE-REVIEW.md](STEP-3-CODE-REVIEW.md)
