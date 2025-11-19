# Step 0: Project Setup and Initial State

## Goal
Set up the project and understand the initial "big commit" that contains all features together.

---

## Prerequisites

- Node.js installed (v14 or higher)
- Git installed
- Gerrit instance running (see gerrit-docker setup)

---

## Setup Instructions

### 1. Initialize the Project

```bash
cd product-api-demo
npm install
```

### 2. Test the Application

**Terminal 1 - Start the server:**
```bash
npm start
```

**Terminal 2 - Run tests:**
```bash
npm test
```

### 3. Initialize Git Repository

```bash
git init
git add .
git commit -m "Add product listing API with filters and sorting"
```

---

## Current Features (All in One Commit)

1. Basic product listing API
2. Category filtering (single category)
3. Price range filtering
4. Stock availability filtering
5. Sorting (price & name)

### The Problem

This commit is too large for effective code review. A reviewer would have to understand all features at once.

---

## What's Next

In **STEP 1**, you'll split this large commit into smaller, logical stacked commits that are easier to review.

**Ready?** Move on to [STEP-1-SPLIT-COMMITS.md](STEP-1-SPLIT-COMMITS.md)
