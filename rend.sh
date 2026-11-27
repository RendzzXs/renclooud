
#!/bin/bash
set -e

# ==========================================
# FITAN RENDA | PERSONAL PORTFOLIO
# UBUNTU 22.04+
# ==========================================

if [ "$EUID" -ne 0 ]; then
  echo "Jalankan sebagai root!"
  exit 1
fi

GREEN='\033[0;32m'
NC='\033[0m'

echo "=================================="
echo "     FITAN RENDA PORTFOLIO"
echo "=================================="

read -rp "Masukkan domain (contoh: rendzz.com): " DOMAIN

if [[ ! "$DOMAIN" =~ ^[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$ ]]; then
  echo "Domain tidak valid!"
  exit 1
fi

read -rp "Email SSL (kosongkan jika belum): " EMAIL

WEB="/var/www/fitan-renda"

echo "[1/5] Installing packages..."

apt-get update
apt-get install -y nginx curl certbot python3-certbot-nginx

echo "[2/5] Creating website..."

mkdir -p "$WEB"

cat > "$WEB/index.html" <<'HTML'
<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<meta name="theme-color" content="#080B09">
<title>Fitan Renda | Personal Portfolio</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&family=Space+Grotesk:wght@400;600;700&display=swap" rel="stylesheet">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

<style>
:root {
 --bg:#080b09;
 --card:#101713;
 --green:#67ff9b;
 --text:#f2fff6;
 --muted:#91a398;
 --border:#23362a;
}

* {
 margin:0;
 padding:0;
 box-sizing:border-box;
 scroll-behavior:smooth;
}

body {
 background:var(--bg);
 color:var(--text);
 font-family:Inter,sans-serif;
}

a {text-decoration:none;color:inherit}

nav {
 position:sticky;
 top:0;
 z-index:10;
 padding:20px 8%;
 display:flex;
 justify-content:space-between;
 align-items:center;
 background:#080b09ed;
 border-bottom:1px solid var(--border);
 backdrop-filter:blur(15px);
}

.logo {
 font-family:"Space Grotesk";
 font-weight:800;
 font-size:19px;
}

.logo span {color:var(--green)}

.nav-status {
 color:var(--green);
 font-size:11px;
}

.container {
 max-width:1000px;
 margin:auto;
 padding:65px 22px;
}

.hero {
 display:grid;
 grid-template-columns:1.4fr .8fr;
 gap:40px;
 align-items:center;
 min-height:430px;
}

.tag {
 color:var(--green);
 font-size:11px;
 letter-spacing:3px;
 margin-bottom:20px;
}

h1 {
 font-family:"Space Grotesk";
 font-size:clamp(40px,7vw,70px);
 line-height:1.08;
 margin-bottom:20px;
}

h1 span {color:var(--green)}

.desc {
 color:var(--muted);
 font-size:14px;
 line-height:2;
 max-width:500px;
}

.profile {
 width:100%;
 max-width:290px;
 aspect-ratio:1;
 object-fit:cover;
 border-radius:25px;
 border:1px solid var(--green);
 box-shadow:0 0 55px #67ff9b20;
 display:block;
 margin:auto;
}

.buttons {
 display:flex;
 gap:12px;
 margin-top:28px;
 flex-wrap:wrap;
}

.btn {
 padding:13px 19px;
 border-radius:9px;
 font-size:12px;
 font-weight:700;
 background:var(--green);
 color:#061009;
}

.btn.secondary {
 color:var(--green);
 background:transparent;
 border:1px solid var(--border);
}

section {margin-top:80px}

.section-title {
 font-family:"Space Grotesk";
 font-size:30px;
 margin-bottom:13px;
}

.section-title span {color:var(--green)}

.subtitle {
 color:var(--muted);
 font-size:13px;
 line-height:1.9;
}

.grid {
 display:grid;
 grid-template-columns:repeat(2,1fr);
 gap:15px;
 margin-top:25px;
}

.card {
 background:var(--card);
 border:1px solid var(--border);
 padding:24px;
 border-radius:15px;
 transition:.25s;
}

.card:hover {
 transform:translateY(-5px);
 border-color:var(--green);
}

.card i {
 color:var(--green);
 font-size:22px;
 margin-bottom:18px;
}

.card h3 {
 font-size:16px;
 margin-bottom:12px;
}

.card p {
 color:var(--muted);
 font-size:12px;
 line-height:1.9;
}

.skills {
 display:flex;
 flex-wrap:wrap;
 gap:10px;
 margin-top:23px;
}

.skill {
 border:1px solid var(--border);
 background:var(--card);
 color:var(--green);
 padding:12px 16px;
 border-radius:8px;
 font-size:12px;
}

.project {
 margin-top:15px;
}

footer {
 text-align:center;
 padding:35px 15px;
 border-top:1px solid var(--border);
 color:var(--muted);
 font-size:11px;
 line-height:2;
}

footer span {color:var(--green)}

@media(max-width:700px) {
 nav {padding:18px}
 .container {padding:45px 18px}
 .hero {grid-template-columns:1fr;gap:35px}
 .hero-content {order:2}
 .profile {max-width:230px}
 .grid {grid-template-columns:1fr}
 section {margin-top:60px}
}
</style>
</head>

<body>

<nav>
 <div class="logo">FITAN <span>RENDA.</span></div>
 <div class="nav-status">
  <i class="fa-solid fa-circle"></i> PORTFOLIO ONLINE
 </div>
</nav>

<main class="container">

<div class="hero">

 <div class="hero-content">
  <div class="tag">
   <i class="fa-solid fa-terminal"></i>
   PERSONAL PORTFOLIO
  </div>

  <h1>Hello,<br>I'm <span>Fitan.</span></h1>

  <p class="desc">
   Selamat datang di website personal saya.
   Saya Fitan Renda, berusia 18 tahun,
   berasal dari Semarang, Indonesia.
   Saya memiliki ketertarikan terhadap teknologi,
   dunia digital, dan pengembangan website.
  </p>

  <div class="buttons">
   <a href="#about" class="btn">
    <i class="fa-solid fa-user"></i> About Me
   </a>

   <a href="#projects" class="btn secondary">
    <i class="fa-solid fa-code"></i> My Projects
   </a>
  </div>
 </div>

 <div>
  <img class="profile"
  src="https://iili.io/oqLznHJ.jpg"
  alt="Fitan Renda profile">
 </div>

</div>

<section id="about">

 <div class="tag">01 / INTRODUCTION</div>
 <h2 class="section-title">About <span>Ren?</span></h2>

 <p class="subtitle">
  Kenali sedikit tentang perjalanan, pemikiran,
  minat, dan tujuan saya.
 </p>

 <div class="grid">

  <div class="card">
   <i class="fa-solid fa-user-astronaut"></i>
   <h3>Who Am I?</h3>
   <p>
    Nama saya Fitan Renda. Saya adalah seseorang
    yang tertarik untuk terus belajar, mencoba
    hal baru, dan mengembangkan kemampuan
    di bidang teknologi.
   </p>
  </div>

  <div class="card">
   <i class="fa-solid fa-location-dot"></i>
   <h3>My Origin</h3>
   <p>
    Saya berasal dari Semarang, Indonesia.
    Tempat di mana perjalanan dan berbagai
    pengalaman hidup saya dimulai.
   </p>
  </div>

  <div class="card">
   <i class="fa-solid fa-laptop-code"></i>
   <h3>My Interest</h3>
   <p>
    Saya menyukai dunia pemrograman,
    pengembangan website, server management,
    teknologi digital, dan eksplorasi software.
   </p>
  </div>

  <div class="card">
   <i class="fa-solid fa-lightbulb"></i>
   <h3>My Mindset</h3>
   <p>
    Saya percaya bahwa belajar tidak selalu
    harus dimulai dari tempat yang sempurna.
    Konsistensi dan kemauan untuk berkembang
    jauh lebih berarti.
   </p>
  </div>

  <div class="card">
   <i class="fa-solid fa-rocket"></i>
   <h3>My Goals</h3>
   <p>
    Saya ingin terus mengembangkan kemampuan
    di bidang teknologi, membangun karya digital,
    dan menciptakan sesuatu yang bermanfaat.
   </p>
  </div>

  <div class="card">
   <i class="fa-solid fa-infinity"></i>
   <h3>Keep Learning</h3>
   <p>
    Perjalanan masih panjang. Setiap kesalahan
    adalah pengalaman dan setiap proses
    adalah kesempatan untuk berkembang.
   </p>
  </div>

 </div>
</section>

<section id="skills">

 <div class="tag">02 / TECHNOLOGY</div>
 <h2 class="section-title">My <span>Skills</span></h2>

 <p class="subtitle">
  Beberapa teknologi yang saya pelajari dan
  eksplorasi dalam perjalanan digital.
 </p>

 <div class="skills">
  <div class="skill"><i class="fa-brands fa-node-js"></i> Node.js</div>
  <div class="skill"><i class="fa-brands fa-html5"></i> HTML</div>
  <div class="skill"><i class="fa-brands fa-css3-alt"></i> CSS</div>
  <div class="skill"><i class="fa-brands fa-js"></i> JavaScript</div>
  <div class="skill"><i class="fa-brands fa-linux"></i> Linux</div>
  <div class="skill"><i class="fa-solid fa-server"></i> VPS</div>
  <div class="skill"><i class="fa-solid fa-terminal"></i> Bash</div>
 </div>
</section>

<section id="projects">

 <div class="tag">03 / MY WORK</div>
 <h2 class="section-title">My <span>Projects</span></h2>

 <p class="subtitle">
  Ruang untuk menampilkan karya, eksperimen,
  dan project digital yang saya bangun.
 </p>

 <div class="grid">

  <div class="card project">
   <i class="fa-solid fa-cloud"></i>
   <h3>Rendzz Clouds</h3>
   <p>
    Personal branding dan ruang pengembangan
    project teknologi berbasis cloud.
   </p>
  </div>

  <div class="card project">
   <i class="fa-solid fa-robot"></i>
   <h3>Automation Projects</h3>
   <p>
    Eksperimen membuat bot dan otomatisasi
    menggunakan JavaScript dan Node.js.
   </p>
  </div>

  <div class="card project">
   <i class="fa-solid fa-globe"></i>
   <h3>Web Development</h3>
   <p>
    Mempelajari dan membangun website
    menggunakan HTML, CSS, dan JavaScript.
   </p>
  </div>

  <div class="card project">
   <i class="fa-solid fa-server"></i>
   <h3>Server Management</h3>
   <p>
    Eksplorasi server Linux, VPS,
    konfigurasi layanan, dan deployment.
   </p>
  </div>

 </div>
</section>

<section>

 <div class="tag">04 / PERSONAL QUOTE</div>
 <h2 class="section-title">My <span>Philosophy</span></h2>

 <div class="card">
  <i class="fa-solid fa-quote-left"></i>
  <p style="font-size:17px;color:white">
   "Tidak harus menjadi yang paling hebat
   hari ini. Yang penting terus belajar,
   berkembang, dan tidak berhenti mencoba."
  </p>
  <p style="margin-top:15px;color:var(--green)">
   — Fitan Renda
  </p>
 </div>
</section>

<section id="contact">
 <div class="tag">05 / GET IN TOUCH</div>
 <h2 class="section-title">Let's <span>Connect.</span></h2>

 <p class="subtitle">
  Terima kasih telah mengunjungi personal portfolio saya.
  Sampai bertemu di perjalanan digital berikutnya.
 </p>
</section>

</main>

<footer>
 <i class="fa-solid fa-terminal"></i>
 <span>FITAN RENDA</span><br>
 PERSONAL PORTFOLIO · SEMARANG, INDONESIA<br>
 © 2026 ALL RIGHTS RESERVED
</footer>

</body>
</html>
HTML

echo "[3/5] Setting permissions..."
chown -R www-data:www-data "$WEB"
chmod -R 755 "$WEB"

echo "[4/5] Configuring Nginx..."

cat > "/etc/nginx/sites-available/$DOMAIN" <<NGINX
server {
    listen 80;
    listen [::]:80;
    server_name $DOMAIN www.$DOMAIN;

    root $WEB;
    index index.html;

    location / {
        try_files \$uri \$uri/ =404;
    }

    location ~ /\. {
        deny all;
    }
}
NGINX

ln -sfn "/etc/nginx/sites-available/$DOMAIN" \
 "/etc/nginx/sites-enabled/$DOMAIN"

nginx -t
systemctl enable nginx
systemctl restart nginx

echo "[5/5] SSL setup..."

if [ -n "$EMAIL" ]; then
 certbot --nginx \
  -d "$DOMAIN" \
  -d "www.$DOMAIN" \
  --non-interactive \
  --agree-tos \
  -m "$EMAIL" \
  --redirect || echo "SSL gagal. Pastikan DNS sudah mengarah ke VPS."
fi

echo ""
echo "=================================="
echo "       INSTALLATION COMPLETE"
echo "=================================="
echo "Website: https://$DOMAIN"
echo "Folder : $WEB"
echo "Server : NGINX"
echo "=================================="
