
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta name="description" content="Discover and download digital products on VENDORA.">
  <title>VENDORA — Your Digital Marketplace</title>
  <style>
    * { box-sizing: border-box; }
    body {
      margin: 0;
      font-family: Arial, sans-serif;
      color: #172033;
      background: #f7f8fc;
    }
    header {
      background: #10182d;
      color: white;
      padding: 22px 7%;
      display: flex;
      justify-content: space-between;
      align-items: center;
    }
    .logo { font-size: 26px; font-weight: 800; letter-spacing: 1px; }
    nav a {
      color: white; text-decoration: none; margin-left: 22px;
      font-size: 14px;
    }
    .hero {
      padding: 85px 7%;
      text-align: center;
      color: white;
      background: linear-gradient(120deg, #172554, #5541b8);
    }
    .hero h1 { font-size: clamp(36px, 6vw, 58px); margin: 0 0 18px; }
    .hero p { font-size: 18px; color: #e1e7ff; }
    .hero a {
      display: inline-block; margin-top: 22px; padding: 15px 28px;
      border-radius: 8px; background: white; color: #273477;
      text-decoration: none; font-weight: bold;
    }
    main { max-width: 1100px; margin: auto; padding: 48px 22px; }
    h2 { font-size: 28px; }
    .categories, .products {
      display: grid; grid-template-columns: repeat(auto-fit, minmax(210px, 1fr));
      gap: 20px;
    }
    .card {
      background: white; padding: 24px; border-radius: 14px;
      box-shadow: 0 5px 20px #1720330d;
    }
    .card h3 { margin-top: 0; }
    .tag { color: #6252c8; font-weight: bold; font-size: 13px; }
    .price { font-size: 20px; font-weight: bold; }
    .notice { color: #64708a; font-size: 13px; }
    footer {
      text-align: center; padding: 30px; background: #10182d;
      color: #dce2f3; margin-top: 40px;
    }
    @media(max-width:600px) {
      header { padding: 18px; }
      nav a { margin-left: 10px; font-size: 12px; }
      .hero { padding: 65px 20px; }
    }
  </style>
</head>
<body>
  <header>
    <div class="logo">VENDORA</div>
    <nav>
      <a href="#categories">Categories</a>
      <a href="#products">Products</a>
    </nav>
  </header>

  <section class="hero">
    <h1>Your Digital World</h1>
    <p>Discover digital products. Shop securely. Download with ease.</p>
    <a href="#products">Explore Products</a>
  </section>

  <main>
    <section id="categories">
      <h2>Explore Categories</h2>
      <div class="categories">
        <div class="card">💻 <h3>Software</h3><p>Useful digital tools.</p></div>
        <div class="card">🎮 <h3>Games</h3><p>Discover digital games.</p></div>
        <div class="card">📚 <h3>Education</h3><p>Learn and grow.</p></div>
        <div class="card">🎨 <h3>Digital Assets</h3><p>Creative resources.</p></div>
      </div>
    </section>

    <section id="products" style="margin-top:50px">
      <h2>Featured Products</h2>
      <div class="products">
        <div class="card">
          <span class="tag">COMING SOON</span>
          <h3>Digital Product One</h3>
          <p>Product description will appear here.</p>
          <p class="price">Price coming soon</p>
          <p class="notice">Purchases will be enabled after setup.</p>
        </div>
        <div class="card">
          <span class="tag">COMING SOON</span>
          <h3>Digital Product Two</h3>
          <p>Product description will appear here.</p>
          <p class="price">Price coming soon</p>
          <p class="notice">Purchases will be enabled after setup.</p>
        </div>
      </div>
    </section>
  </main>

  <footer>
    <p>© 2026 VENDORA. All rights reserved.</p>
    <p>Your Digital World, One Click Away.</p>
  </footer>
</body>
</html>
