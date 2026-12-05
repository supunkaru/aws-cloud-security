#!/bin/bash

yum install -y httpd
systemctl start httpd
systemctl enable httpd

# Create a harmless, animated security incident simulation page.
# This is visual content only; it does not exploit CVE-2017-3506.

cat << 'EOF' >/var/www/html/exploit-vulnerability-CVE-2017-3506.html
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Gexanto | Red Team Console Simulation</title>
<link href="https://fonts.googleapis.com/css2?family=Share+Tech+Mono&display=swap" rel="stylesheet">
<style>
    body {
        background: radial-gradient(circle at top left, #24194b, #080f1c 65%, #062c35);
        color: #d8e2f0;
        font-family: 'Share Tech Mono', monospace;
        display: flex;
        justify-content: center;
        align-items: center;
        min-height: 100vh;
        margin: 0;
        padding: 2rem;
        text-align: left;
        box-sizing: border-box;
    }
    .console {
        width: 100%;
        max-width: 880px;
        background: #101b2e;
        border: 1px solid #33445d;
        border-radius: 18px;
        overflow: hidden;
        box-shadow: 0 20px 70px rgba(0,0,0,.4);
    }
    .topbar {
        display: flex;
        justify-content: space-between;
        gap: 1rem;
        padding: 18px 24px;
        background: #1d2a40;
        color: #61e4ef;
        font-weight: bold;
        letter-spacing: 1px;
    }
    .status { color: #ff9b9b; }
    .body { padding: 30px; }
    .details {
        display: grid;
        grid-template-columns: repeat(3, 1fr);
        gap: 14px;
        margin-bottom: 28px;
    }
    .detail {
        background: #202d43;
        border: 1px solid #35455e;
        border-radius: 12px;
        padding: 14px;
        color: #9eacc0;
    }
    .detail strong {
        display: block;
        color: #f1f5f9;
        margin-top: 8px;
        overflow-wrap: anywhere;
    }
    .line {
        margin: 17px 0;
        opacity: 0;
        transition: opacity .5s ease;
        font-size: 1.08rem;
    }
    .line.visible { opacity: 1; }
    .cyan { color: #54e5ee; }
    .green { color: #58e69a; }
    .red { color: #ff777f; }
    .progress {
        height: 9px;
        margin-top: 42px;
        background: linear-gradient(90deg, #743cf0, #08c7d4);
        border-radius: 20px;
    }
    @media(max-width: 650px) {
        .details { grid-template-columns: 1fr; }
        .topbar { flex-direction: column; }
        .body { padding: 20px; }
        .line { font-size: .9rem; }
    }
</style>
</head>
<body>
<div class="console">
    <div class="topbar">
        <span>GEXANTO // RED TEAM CONSOLE</span>
        <span class="status">● Simulation active</span>
    </div>
    <div class="body">
        <div class="details">
            <div class="detail">Target<strong>gexanto-web-01</strong></div>
            <div class="detail">Scenario<strong>Security assessment demo</strong></div>
            <div class="detail">Mode<strong>Visual simulation</strong></div>
        </div>
        <div class="line"><span class="cyan">[*]</span> Initialising controlled security simulation...</div>
        <div class="line"><span class="green">[+]</span> Demonstration environment ready</div>
        <div class="line"><span class="cyan">[*]</span> Displaying illustrative assessment events...</div>
        <div class="line"><span class="red">[!]</span> Incident response workflow required</div>
        <div class="line"><span class="green">[+]</span> Simulation complete</div>
        <div class="progress"></div>
    </div>
</div>
<script>
    const lines = Array.from(document.getElementsByClassName("line"));
    lines.forEach(function(line, index) {
        setTimeout(function() {
            line.classList.add("visible");
        }, 500 + index * 1750);
    });
</script>
</body>
</html>
EOF

# Create the Gexanto homepage

cat << 'EOF' >/var/www/html/index.html
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Welcome to Gexanto</title>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
<style>
    * { box-sizing: border-box; }
    body {
        background: radial-gradient(circle at top left, #242052, #080f20 60%, #06353a);
        color: white;
        font-family: "Inter", sans-serif;
        margin: 0;
        min-height: 100vh;
        display: flex;
        flex-direction: column;
    }
    nav {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 28px max(7%, calc((100% - 1320px)/2));
    }
    .logo {
        font-size: 1.6rem;
        font-weight: 800;
        letter-spacing: 2px;
        background: linear-gradient(90deg, #8795ff, #20d6c1);
        -webkit-background-clip: text;
        background-clip: text;
        color: transparent;
    }
    nav a {
        color: #d9e3f5;
        text-decoration: none;
        margin-left: 28px;
    }
    main {
        width: 100%;
        max-width: 1320px;
        margin: auto;
        padding: 55px 7% 70px;
        text-align: center;
    }
    h1 {
        font-size: clamp(2.3rem, 5vw, 4rem);
        margin: 30px 0 16px;
    }
    h1 span {
        background: linear-gradient(90deg, #8795ff, #20d6c1);
        -webkit-background-clip: text;
        background-clip: text;
        color: transparent;
    }
    .intro {
        color: #b9c5d9;
        font-size: 1.2rem;
        margin-bottom: 34px;
    }
    .button {
        display: inline-block;
        color: #071526;
        background: linear-gradient(90deg, #8795ff, #20d6c1);
        border-radius: 28px;
        padding: 15px 34px;
        font-weight: 700;
        text-decoration: none;
    }
    .cards {
        display: grid;
        grid-template-columns: repeat(3, 1fr);
        gap: 26px;
        margin-top: 65px;
    }
    .card {
        text-align: left;
        padding: 32px;
        border: 1px solid rgba(180,200,230,.18);
        border-radius: 18px;
        background: rgba(255,255,255,.07);
        min-height: 205px;
    }
    .icon {
        display: inline-flex;
        width: 52px;
        height: 52px;
        align-items: center;
        justify-content: center;
        background: rgba(89,190,220,.2);
        border-radius: 12px;
        font-size: 1.5rem;
    }
    .card h2 { font-size: 1.35rem; margin: 20px 0 10px; }
    .card p { color: #b9c5d9; line-height: 1.7; margin: 0; }
    footer {
        border-top: 1px solid rgba(255,255,255,.1);
        color: #8192ad;
        text-align: center;
        padding: 28px;
    }
    @media(max-width: 760px) {
        nav { padding: 22px 6%; }
        nav a { margin-left: 12px; font-size: .85rem; }
        .cards { grid-template-columns: 1fr; margin-top: 42px; }
        main { padding-top: 35px; }
    }
</style>
</head>
<body>
<nav>
    <div class="logo">GEXANTO</div>
    <div>
        <a href="#services">Services</a>
        <a href="#locations">Locations</a>
        <a href="#careers">Careers</a>
    </div>
</nav>
<main>
    <h1>Welcome to <span>Gexanto</span></h1>
    <p class="intro">Smart, secure solutions that keep your business moving forward.</p>
    <a class="button" href="#services">Explore Our Services</a>
    <section class="cards" id="services">
        <article class="card">
            <div class="icon">⚙</div>
            <h2>Our Services</h2>
            <p>Explore the range of technology and digital services we offer to meet your needs.</p>
        </article>
        <article class="card" id="locations">
            <div class="icon">🌍</div>
            <h2>Locations</h2>
            <p>Discover our service locations and the teams supporting customers across the region.</p>
        </article>
        <article class="card" id="careers">
            <div class="icon">▣</div>
            <h2>Careers</h2>
            <p>Explore opportunities to join our team and help build reliable digital experiences.</p>
        </article>
    </section>
</main>
<footer>© Gexanto. All rights reserved.</footer>
</body>
</html>
EOF

# Set file ownership and permissions
chown -R apache:apache /var/www/html
chmod 644 /var/www/html/index.html
chmod 644 /var/www/html/exploit-vulnerability-CVE-2017-3506.html

# Restart Apache
systemctl restart httpd
