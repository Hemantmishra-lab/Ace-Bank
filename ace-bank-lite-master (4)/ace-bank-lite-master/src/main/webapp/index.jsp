<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Welcome to AceBank Lite</title>

<link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;600;700;800&display=swap" rel="stylesheet">

<style>

:root{
    --primary:#1e3a8a;
    --secondary:#fbbf24;
    --glass:rgba(255,255,255,0.15);
}

*{
    box-sizing:border-box;
}

body{
    margin:0;
    font-family:'Plus Jakarta Sans',sans-serif;
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:
        radial-gradient(circle at 20% 20%, #3b82f6, transparent 40%),
        radial-gradient(circle at 80% 10%, #fbbf24, transparent 35%),
        radial-gradient(circle at 10% 90%, #1e40af, transparent 40%),
        linear-gradient(135deg,#020617,#020617);
    overflow:hidden;
}

/* floating background blobs */

.blob{
    position:absolute;
    width:300px;
    height:300px;
    background:linear-gradient(135deg,#3b82f6,#fbbf24);
    filter:blur(90px);
    opacity:.45;
    animation:float 10s infinite ease-in-out alternate;
}

.blob.b1{ top:-80px; left:-80px;}
.blob.b2{ bottom:-100px; right:-60px; animation-delay:2s;}

@keyframes float{
    from{transform:translateY(0);}
    to{transform:translateY(60px);}
}

/* glass card */

.hero{
    position:relative;
    z-index:10;
    padding:3.5rem 3.8rem;
    border-radius:24px;
    background:linear-gradient(
        180deg,
        rgba(255,255,255,.20),
        rgba(255,255,255,.05)
    );
    backdrop-filter:blur(18px);
    -webkit-backdrop-filter:blur(18px);
    box-shadow:
        0 25px 50px rgba(0,0,0,.35),
        inset 0 0 0 1px rgba(255,255,255,.25);
    text-align:center;
    max-width:560px;
    animation:cardIn 1s ease;
}

@keyframes cardIn{
    from{opacity:0; transform:translateY(40px) scale(.95);}
    to{opacity:1; transform:none;}
}

h1{
    font-size:3.2rem;
    margin:0 0 .8rem 0;
    letter-spacing:.5px;
    color:white;
    text-shadow:0 10px 25px rgba(0,0,0,.4);
}

h1 span{
    color:var(--secondary);
    text-shadow:0 0 25px rgba(251,191,36,.8);
}

p{
    font-size:1.15rem;
    color:#e5e7eb;
    margin-bottom:2.8rem;
    line-height:1.6;
}

/* buttons */

.btn-group{
    display:flex;
    gap:1.4rem;
    justify-content:center;
    flex-wrap:wrap;
}

.btn{
    position:relative;
    overflow:hidden;
    padding:15px 38px;
    border-radius:14px;
    text-decoration:none;
    font-weight:800;
    letter-spacing:.4px;
    transition:.35s ease;
}

.btn-login{
    color:white;
    background:
        linear-gradient(135deg,#2563eb,#1e40af);
    box-shadow:
        0 12px 25px rgba(37,99,235,.45);
}

.btn-signup{
    color:white;
    border:1.5px solid rgba(255,255,255,.4);
    background:linear-gradient(
        135deg,
        rgba(255,255,255,.25),
        rgba(255,255,255,.05)
    );
    backdrop-filter:blur(8px);
}

/* shine effect */

.btn::before{
    content:"";
    position:absolute;
    top:0;
    left:-120%;
    width:120%;
    height:100%;
    background:linear-gradient(
        120deg,
        transparent,
        rgba(255,255,255,.45),
        transparent
    );
    transition:.6s;
}

.btn:hover::before{
    left:120%;
}

.btn:hover{
    transform:translateY(-5px) scale(1.03);
}

.btn-login:hover{
    box-shadow:
        0 20px 40px rgba(37,99,235,.6);
}

.btn-signup:hover{
    box-shadow:
        0 15px 35px rgba(255,255,255,.25);
}

/* subtle bottom glow line */

.hero::after{
    content:"";
    position:absolute;
    left:50%;
    bottom:-1px;
    transform:translateX(-50%);
    width:70%;
    height:2px;
    background:linear-gradient(90deg,transparent,#60a5fa,transparent);
}

/* responsive */

@media(max-width:600px){

    .hero{
        padding:2.5rem 2rem;
    }

    h1{
        font-size:2.4rem;
    }

    p{
        font-size:1rem;
    }
}

</style>
</head>

<body>

<div class="blob b1"></div>
<div class="blob b2"></div>

<div class="hero">
    <h1>Ace<span>Bank</span> Lite</h1>
    <p>Smart Banking for a Smarter You. Secure, Fast, and Reliable.</p>

    <div class="btn-group">
        <a href="login.jsp" class="btn btn-login">Login to Account</a>
        <a href="sign-up.jsp" class="btn btn-signup">Join Now</a>
    </div>
</div>

</body>
</html>