# Test fixture: g-apply-approved

Builds the small test site for this case. scripts/run-evals.md turns the code block below into fixture.sh in a temporary folder at run time; it is kept as Markdown here because the plugin directory accepts no script files.

````bash
set -euo pipefail
mkdir -p src/pages public
cat > package.json <<'EOF'
{ "name": "two-sisters", "private": true, "scripts": { "build": "astro build" } }
EOF
cat > src/pages/index.astro <<'EOF'
---
const title = "Two Sisters Bakery";
---
<html lang="en">
  <head><title>{title}</title></head>
  <body>
    <section class="hero">
      <h1>Welcome to Two Sisters Bakery</h1>
      <p>Nestled in the heart of Salida, we are passionate about crafting artisanal breads that elevate your everyday.</p>
      <a href="/contact">Learn more</a>
    </section>
    <section class="cards">
      <h2>Why choose us?</h2>
      <div class="card"><h3>Quality</h3><p>Only the finest ingredients.</p></div>
      <div class="card"><h3>Passion</h3><p>Baked with love every day.</p></div>
      <div class="card"><h3>Community</h3><p>A vibrant hub for all.</p></div>
    </section>
    <img src="/stock-bread.jpg">
  </body>
</html>
EOF
touch public/ovens.jpg public/stock-bread.jpg
````
