const express = require('express');
const fs = require('fs');
const path = require('path');
const app = express();
const PORT = 3000;

// Load products data
const productsPath = path.join(__dirname, 'products.json');
const products = JSON.parse(fs.readFileSync(productsPath, 'utf8'));

// Middleware for JSON responses
app.use(express.json());

// GET /products with filtering and sorting
app.get('/products', (req, res) => {
  let result = [...products];

  // Filter by category (single category)
  if (req.query.category) {
    result = result.filter(p => p.category === req.query.category);
  }

  // Filter by price range
  if (req.query.minPrice) {
    const minPrice = parseFloat(req.query.minPrice);
    result = result.filter(p => p.price >= minPrice);
  }
  if (req.query.maxPrice) {
    const maxPrice = parseFloat(req.query.maxPrice);
    result = result.filter(p => p.price <= maxPrice);
  }

  // Filter by stock availability
  if (req.query.inStock !== undefined) {
    const inStock = req.query.inStock === 'true';
    result = result.filter(p => p.inStock === inStock);
  }

  // Sort by price
  if (req.query.sort === 'price-asc') {
    result.sort((a, b) => a.price - b.price);
  } else if (req.query.sort === 'price-desc') {
    result.sort((a, b) => b.price - a.price);
  } else if (req.query.sort === 'name-asc') {
    result.sort((a, b) => a.name.localeCompare(b.name));
  } else if (req.query.sort === 'name-desc') {
    result.sort((a, b) => b.name.localeCompare(a.name));
  }

  res.json({
    count: result.length,
    products: result,
    filters: {
      category: req.query.category || 'all',
      minPrice: req.query.minPrice || 'none',
      maxPrice: req.query.maxPrice || 'none',
      inStock: req.query.inStock || 'all',
      sort: req.query.sort || 'none'
    }
  });
});

// GET /products/:id - Get single product
app.get('/products/:id', (req, res) => {
  const product = products.find(p => p.id === parseInt(req.params.id));

  if (!product) {
    return res.status(404).json({ error: 'Product not found' });
  }

  res.json(product);
});

// GET /categories - Get all available categories
app.get('/categories', (req, res) => {
  const categories = [...new Set(products.map(p => p.category))];
  res.json({
    count: categories.length,
    categories: categories.sort()
  });
});

// Root endpoint
app.get('/', (req, res) => {
  res.json({
    message: 'Product API - GitButler Demo',
    endpoints: {
      'GET /products': 'List all products with optional filters',
      'GET /products/:id': 'Get a single product by ID',
      'GET /categories': 'Get all available categories'
    },
    filters: {
      category: 'Filter by category (e.g., ?category=electronics)',
      minPrice: 'Filter by minimum price (e.g., ?minPrice=100)',
      maxPrice: 'Filter by maximum price (e.g., ?maxPrice=500)',
      inStock: 'Filter by stock status (e.g., ?inStock=true)',
      sort: 'Sort results (price-asc, price-desc, name-asc, name-desc)'
    }
  });
});

// Start server
app.listen(PORT, () => {
  console.log(`🚀 Product API running on http://localhost:${PORT}`);
  console.log(`📦 Loaded ${products.length} products`);
  console.log(`\n📖 Try these endpoints:`);
  console.log(`   http://localhost:${PORT}/`);
  console.log(`   http://localhost:${PORT}/products`);
  console.log(`   http://localhost:${PORT}/products?category=electronics`);
  console.log(`   http://localhost:${PORT}/products?minPrice=100&maxPrice=300`);
  console.log(`   http://localhost:${PORT}/categories`);
});

module.exports = app;
