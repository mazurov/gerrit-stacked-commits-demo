const http = require('http');

const BASE_URL = 'http://localhost:3000';

// Helper function to make GET requests
function makeRequest(endpoint) {
  return new Promise((resolve, reject) => {
    http.get(`${BASE_URL}${endpoint}`, (res) => {
      let data = '';
      res.on('data', (chunk) => data += chunk);
      res.on('end', () => {
        try {
          resolve({ status: res.statusCode, data: JSON.parse(data) });
        } catch (e) {
          reject(e);
        }
      });
    }).on('error', reject);
  });
}

// Test suite
async function runTests() {
  console.log('🧪 Running API Tests...\n');

  const tests = [
    {
      name: 'Get all products',
      endpoint: '/products',
      validate: (res) => res.data.count === 10
    },
    {
      name: 'Filter by electronics category',
      endpoint: '/products?category=electronics',
      validate: (res) => res.data.count === 4 && res.data.products.every(p => p.category === 'electronics')
    },
    {
      name: 'Filter by furniture category',
      endpoint: '/products?category=furniture',
      validate: (res) => res.data.count === 3 && res.data.products.every(p => p.category === 'furniture')
    },
    {
      name: 'Filter by price range (100-300)',
      endpoint: '/products?minPrice=100&maxPrice=300',
      validate: (res) => res.data.products.every(p => p.price >= 100 && p.price <= 300)
    },
    {
      name: 'Filter by in-stock items',
      endpoint: '/products?inStock=true',
      validate: (res) => res.data.products.every(p => p.inStock === true)
    },
    {
      name: 'Sort by price ascending',
      endpoint: '/products?sort=price-asc',
      validate: (res) => {
        const prices = res.data.products.map(p => p.price);
        return prices.every((price, i) => i === 0 || price >= prices[i - 1]);
      }
    },
    {
      name: 'Sort by price descending',
      endpoint: '/products?sort=price-desc',
      validate: (res) => {
        const prices = res.data.products.map(p => p.price);
        return prices.every((price, i) => i === 0 || price <= prices[i - 1]);
      }
    },
    {
      name: 'Combined: electronics under $300, sorted by price',
      endpoint: '/products?category=electronics&maxPrice=300&sort=price-asc',
      validate: (res) => {
        return res.data.products.every(p => p.category === 'electronics' && p.price <= 300) &&
               res.data.products.map(p => p.price).every((price, i, arr) => i === 0 || price >= arr[i - 1]);
      }
    },
    {
      name: 'Get single product by ID',
      endpoint: '/products/1',
      validate: (res) => res.data.id === 1 && res.data.name
    },
    {
      name: 'Get all categories',
      endpoint: '/categories',
      validate: (res) => res.data.count === 3 && res.data.categories.includes('electronics')
    }
  ];

  let passed = 0;
  let failed = 0;

  for (const test of tests) {
    try {
      const result = await makeRequest(test.endpoint);
      const valid = test.validate(result);

      if (valid) {
        console.log(`✅ ${test.name}`);
        passed++;
      } else {
        console.log(`❌ ${test.name} - Validation failed`);
        failed++;
      }
    } catch (error) {
      console.log(`❌ ${test.name} - Error: ${error.message}`);
      failed++;
    }
  }

  console.log(`\n📊 Results: ${passed} passed, ${failed} failed out of ${tests.length} tests`);

  if (failed === 0) {
    console.log('🎉 All tests passed!');
  }

  process.exit(failed === 0 ? 0 : 1);
}

// Wait for server to be ready
console.log('⏳ Waiting for server to be ready...');
setTimeout(runTests, 1000);
