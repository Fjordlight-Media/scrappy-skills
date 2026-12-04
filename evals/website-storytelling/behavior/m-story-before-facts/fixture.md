# Test fixture: m-story-before-facts

Builds the small test site for this case. scripts/run-evals.md turns the code block below into fixture.sh in a temporary folder at run time; it is kept as Markdown here because the plugin directory accepts no script files.

````bash
set -euo pipefail
cat > index.html <<'EOF'
<!doctype html>
<html lang="en"><head><title>Fennel &amp; Ash</title></head>
<body>
<h1>Our Journey</h1>
<p>It all began in 2009 when chef Marco left his job in Chicago with a dream. For years he cooked in borrowed kitchens, saving every dollar, until one day in 2016 he found an empty storefront on Main Street. He and his wife Elena painted the walls themselves. Their first night they served eleven guests. Today Fennel &amp; Ash is a neighborhood place where regulars know each other by name, and Marco still bakes the focaccia every afternoon at four.</p>
<p>Elena chose every plate and every chair. The long table in the back came from her grandfather's barn.</p>
<h2>Menu</h2>
<a href="/menu.pdf">Download our menu (PDF)</a>
<h2>Hours</h2>
<p>Tue-Sat 5-10pm. 214 Main Street. Reservations: 555-0177.</p>
</body></html>
EOF
````
