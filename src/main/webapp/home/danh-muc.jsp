<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%-- Nếu dùng JSTL 3.0 (Tomcat 10.1+), đổi uri thành: jakarta.tags.core / jakarta.tags.fmt --%>

<c:set var="ctx" value="${pageContext.request.contextPath}" />
<c:set var="dm" value="${danhMucHienTai}" />
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title><c:out value="${empty dm ? 'Tất cả sản phẩm' : dm.tenDanhMuc}"/> - Nông Sản Xanh</title>

<script>
(function(){try{var t=localStorage.getItem('theme');if(t){document.documentElement.setAttribute('data-theme',t);document.documentElement.setAttribute('data-bs-theme',t);}}catch(e){}})();
</script>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Be+Vietnam+Pro:wght@400;500;600;700;800&display=swap" rel="stylesheet">

<style>
:root{
  --g800:#1b6b34; --g700:#2e7d32; --g500:#4caf50; --g100:#e8f5e9;
  --orange:#ff7a00; --bg:#fbfdf6; --bg2:#f0f7ec; --card:#ffffff; --text:#1f2d24; --muted:#66756b;
  --line:#e0ecdc; --head:#14532d; --shadow:rgba(20,83,45,.12); --price:#e53935;
}
[data-theme="dark"]{
  --bg:#081428; --bg2:#0c1b36; --card:#10203c; --text:#e8f1ff; --muted:#9db3cf; --line:rgba(110,170,255,.2);
  --head:#9fe0ff; --g700:#35c9a0; --g100:rgba(53,201,160,.14); --shadow:rgba(0,0,0,.5); --price:#ff7a6b;
}
body{font-family:'Be Vietnam Pro',sans-serif;background:var(--bg);color:var(--text);transition:background .3s,color .3s}
a{text-decoration:none}
.text-muted{color:var(--muted)!important}

/* ---- Header gọn ---- */
.bar{background:var(--card);border-bottom:1px solid var(--line);position:sticky;top:0;z-index:50}
.bar .in{display:flex;align-items:center;gap:16px;padding:12px 0}
.brand{display:flex;align-items:center;gap:8px;color:var(--g700);font-weight:800;font-size:1.25rem}
.brand i{font-size:1.8rem}
.bar .back{margin-left:auto;color:var(--g700);font-weight:600;font-size:.92rem}
.bar .back:hover{color:var(--orange)}
.crumb{font-size:.88rem;color:var(--muted);padding:16px 0 12px}
.crumb a{color:var(--g700)}
.crumb span{margin:0 6px}

/* ---- Banner danh mục ---- */
.cat-hero{position:relative;border-radius:22px;overflow:hidden;color:#fff;padding:44px 36px;margin-bottom:26px;
  background:linear-gradient(135deg,#1b6b34,#14532d) center/cover;box-shadow:0 12px 30px var(--shadow)}
.cat-hero::before{content:"";position:absolute;inset:0;background:linear-gradient(95deg,rgba(6,38,20,.88),rgba(6,38,20,.45) 70%,rgba(6,38,20,.2))}
.cat-hero > *{position:relative}
.cat-hero .ic{width:60px;height:60px;border-radius:16px;background:rgba(255,255,255,.18);display:grid;place-items:center;font-size:1.7rem;margin-bottom:14px;backdrop-filter:blur(6px)}
.cat-hero h1{font-weight:800;font-size:clamp(1.6rem,3vw,2.3rem);margin:0 0 6px}
.cat-hero p{margin:0;opacity:.92;max-width:520px}
.cat-hero .cnt{display:inline-block;margin-top:14px;background:var(--orange);padding:5px 14px;border-radius:50px;font-size:.82rem;font-weight:700}

/* ---- Thanh bên ---- */
.side{position:sticky;top:78px;background:var(--card);border:1px solid var(--line);border-radius:18px;padding:10px}
.side h6{font-weight:800;color:var(--head);padding:8px 12px 6px;margin:0;font-size:.95rem}
.side a{display:flex;align-items:center;gap:10px;padding:10px 12px;border-radius:12px;color:var(--text);font-weight:500;font-size:.92rem}
.side a i{width:20px;text-align:center;color:var(--g700)}
.side a .n{margin-left:auto;font-size:.76rem;color:var(--muted);background:var(--bg2);padding:2px 9px;border-radius:50px}
.side a:hover{background:var(--g100)}
.side a.on{background:var(--g700);color:#fff}
.side a.on i{color:#fff}
.side a.on .n{background:rgba(255,255,255,.22);color:#fff}

/* ---- Thanh công cụ ---- */
.tool{display:flex;flex-wrap:wrap;gap:10px;align-items:center;justify-content:space-between;margin-bottom:18px}
.tool .res{font-size:.92rem;color:var(--muted)}
.tool .res b{color:var(--text)}
.tool form{display:flex;gap:8px;flex-wrap:wrap}
.tool .s{display:flex;border:2px solid var(--g700);border-radius:50px;overflow:hidden;background:var(--card)}
.tool .s input{border:0;background:transparent;color:var(--text);padding:7px 14px;outline:0;width:190px}
.tool .s button{border:0;background:var(--g700);color:#fff;padding:0 16px}
.tool select{border:2px solid var(--line);background:var(--card);color:var(--text);border-radius:50px;padding:7px 14px;font-size:.9rem}

/* ---- Lưới sản phẩm ---- */
.grid{display:grid;grid-template-columns:repeat(3,1fr);gap:20px}
.pc{background:var(--card);border:1px solid var(--line);border-radius:18px;overflow:hidden;display:flex;flex-direction:column;transition:transform .25s,box-shadow .25s,border-color .25s}
.pc:hover{transform:translateY(-4px);box-shadow:0 14px 30px var(--shadow);border-color:var(--g500)}
.pc .img{position:relative;aspect-ratio:1/1;background:var(--bg2);overflow:hidden}
.pc .img img{width:100%;height:100%;object-fit:cover}
.pc .off{position:absolute;top:10px;left:10px;background:var(--orange);color:#fff;font-weight:700;font-size:.76rem;padding:4px 10px;border-radius:50px}
.pc .hot{position:absolute;top:10px;right:10px;background:#fff;color:#e53935;font-size:.74rem;font-weight:700;padding:4px 10px;border-radius:50px}
.pc .out{position:absolute;inset:0;background:rgba(0,0,0,.55);color:#fff;display:grid;place-items:center;font-weight:700}
.pc .bd{padding:14px 16px 16px;display:flex;flex-direction:column;flex:1}
.pc .org{font-size:.76rem;color:var(--muted);margin-bottom:4px}
.pc h5{font-size:1rem;font-weight:700;color:var(--text);margin:0 0 6px;display:-webkit-box;-webkit-line-clamp:2;-webkit-box-orient:vertical;overflow:hidden;min-height:2.6em}
.pc .ds{font-size:.82rem;color:var(--muted);flex:1;display:-webkit-box;-webkit-line-clamp:2;-webkit-box-orient:vertical;overflow:hidden;margin-bottom:10px}
.pc .pr{display:flex;align-items:baseline;gap:8px;flex-wrap:wrap;margin-bottom:12px}
.pc .pr b{font-size:1.25rem;color:var(--price);font-weight:800}
.pc .pr s{font-size:.82rem;color:var(--muted)}
.pc .pr small{font-size:.76rem;color:var(--muted)}
.pc .ac{display:grid;grid-template-columns:1fr 1fr;gap:8px}
.b1,.b2{text-align:center;border-radius:50px;padding:8px 4px;font-size:.84rem;font-weight:600;white-space:nowrap;border:2px solid var(--g700)}
.b1{color:var(--g700)}
.b1:hover{background:var(--g700);color:#fff}
.b2{background:var(--g700);color:#fff}
.b2:hover{background:var(--orange);border-color:var(--orange);color:#fff}
.b2.dis{opacity:.45;pointer-events:none}

.empty{text-align:center;padding:60px 20px;color:var(--muted);background:var(--card);border:1px dashed var(--line);border-radius:18px}
.empty i{font-size:2.6rem}
.empty a{display:inline-block;margin-top:12px;color:#fff;background:var(--g700);padding:8px 22px;border-radius:50px;font-weight:600}

/* ---- Responsive ---- */
@media(max-width:1199px){.grid{grid-template-columns:repeat(2,1fr)}}
@media(max-width:991px){
  .side{position:static;display:flex;gap:6px;overflow-x:auto;padding:8px;margin-bottom:18px}
  .side h6{display:none}
  .side a{white-space:nowrap;flex-shrink:0;border:1px solid var(--line)}
}
@media(max-width:575px){
  .grid{grid-template-columns:repeat(2,1fr);gap:12px}
  .cat-hero{padding:28px 20px}
  .tool .s input{width:130px}
  .pc .ac{grid-template-columns:1fr}
}
.toast-mini{position:fixed;left:50%;bottom:30px;transform:translate(-50%,120px);background:#14532d;color:#fff;padding:12px 24px;border-radius:50px;z-index:2200;transition:.4s}
.toast-mini.show{transform:translate(-50%,0)}
/* Presentation-only enhancement. Existing forms, routes and conditions retained. */
:root{--g800:#174b35;--g700:#26734c;--g500:#76a962;--bg:#f8f9f1;--bg2:#edf2e4;--head:#204b35;--orange:#df8a40;--price:#b7502b;--line:#e2e8d8}
body{background:radial-gradient(ellipse at 95% 8%,#e4edd7,transparent 40%),var(--bg);overflow-x:hidden}
.bar{background:var(--card);box-shadow:0 5px 30px var(--shadow)}.bar .in{min-height:78px}.brand{letter-spacing:-.8px}.brand i{display:grid;place-items:center;background:var(--g100);width:44px;height:44px;border-radius:14px;transform:rotate(-8deg)}.bar .back{font-size:.8rem;border:1px solid var(--line);padding:10px 15px;border-radius:30px}.crumb{padding:24px 0;font-size:.76rem}
.cat-hero{min-height:310px;border-radius:30px;padding:45px 40px;margin-bottom:22px;isolation:isolate;background:radial-gradient(circle at 90% 30%,#739558,transparent 50%),linear-gradient(115deg,#173f2e,#2e6849)}.cat-hero:before{z-index:-1;background:linear-gradient(90deg,#123a2eed,#123a2e40)}.cat-hero:after{content:'🥬';position:absolute;right:5%;top:30px;font-size:150px;line-height:1.3;filter:drop-shadow(0 24px 16px #061e2755);transform:rotate(-15deg);animation:leafFloat 7s ease-in-out infinite;pointer-events:none;z-index:-1}.cat-hero h1{max-width:70%;font-size:clamp(27px,4vw,46px);letter-spacing:-1.7px;line-height:1.2}.cat-hero p{max-width:60%;font-size:.88rem;line-height:1.9;margin-top:12px}.cat-hero .ic{width:44px;height:44px;font-size:1.1rem;border:1px solid #ffffff38;border-radius:13px}.cat-hero .cnt{margin-top:20px;background:#d9edb6;color:#264c33;padding:7px 16px;font-size:.74rem}
.editorial{display:grid;grid-template-columns:1.35fr 1fr;gap:20px;margin:22px 0 30px}.story-main{position:relative;display:flex;align-items:center;min-height:280px;border-radius:26px;overflow:hidden;background:#ecebd9;border:1px solid var(--line);padding:28px}.story-copy{width:57%;position:relative;z-index:2}.kicker{text-transform:uppercase;letter-spacing:2px;font-size:9px;font-weight:800;color:var(--g700);display:block;margin-bottom:12px}.story-copy h2{font-size:clamp(23px,3vw,35px);font-weight:800;color:var(--head);letter-spacing:-1.2px;line-height:1.25}.story-copy p{font-size:12px;color:var(--muted);line-height:1.9;margin:15px 0}.story-link{display:inline-flex;align-items:center;gap:10px;font-size:11px;font-weight:700;background:var(--g700);color:#fff;border-radius:30px;padding:11px 18px}.story-link:hover{color:#fff;background:var(--g800)}.story-visual{position:absolute;width:44%;right:0;inset-block:0;perspective:800px;display:grid;place-items:center}.story-visual img{width:90%;height:75%;object-fit:cover;border-radius:95px 95px 35px 35px;transform:rotate(8deg);box-shadow:10px 17px 0 #719d5c33,0 20px 30px #214b3426;transition:transform .6s}.story-main:hover .story-visual img{transform:perspective(700px) rotateY(-10deg) rotateZ(3deg)}.floating-seal{position:absolute;bottom:16px;left:0;border-radius:18px;padding:10px 14px;background:var(--card);box-shadow:0 8px 20px var(--shadow);font-size:11px;color:var(--g700);font-weight:700;animation:sealFloat 6s ease-in-out infinite}
.story-stack{display:grid;gap:16px}.mini-story{position:relative;border:1px solid var(--line);border-radius:23px;padding:23px 125px 23px 24px;overflow:hidden;background:var(--card);min-height:137px}.mini-story h3{font-weight:800;font-size:17px;color:var(--head);letter-spacing:-.5px;margin-bottom:7px}.mini-story p{font-size:11px;line-height:1.8;color:var(--muted);margin:0}.mini-story img{position:absolute;right:0;top:0;width:105px;height:100%;object-fit:cover;transition:transform .7s}.mini-story:hover img{transform:scale(1.08)}.mini-story .kicker{font-size:8px;margin-bottom:7px}.mini-story.promo{background:#f6ebda}.mini-story.promo .kicker{color:#9b552e}
.catalog-intro{display:flex;justify-content:space-between;align-items:end;gap:16px;margin:32px 0 20px}.catalog-intro h2{font-size:24px;font-weight:800;color:var(--head);letter-spacing:-.8px;margin:0}.catalog-intro p{font-size:11px;color:var(--muted);margin:7px 0 0}.catalog-intro>span{color:var(--g700);font-size:10px;letter-spacing:1px}
.side{border-radius:22px;padding:15px;box-shadow:0 10px 25px var(--shadow)}.side h6{font-size:12px;letter-spacing:1px;text-transform:uppercase;padding:12px}.side a{font-size:12px;padding:13px 11px;transition:transform .2s,background .2s}.side a:hover{transform:translateX(3px)}.side a.on{background:linear-gradient(120deg,#23513b,#3d8056);box-shadow:0 6px 12px #1c593321}.side a .n{font-size:10px}
.tool{padding:15px;border:1px solid var(--line);background:var(--card);border-radius:18px;gap:12px}.tool .res{font-size:11px}.tool .s{border-width:1px}.tool .s input{font-size:12px;width:170px;padding:10px 13px}.tool select{font-size:11px;border-width:1px;padding:10px 12px;max-width:100%}.tool form{max-width:100%}
.grid{gap:20px;perspective:1200px}.pc{border-radius:22px;box-shadow:0 5px 12px #234b2805;transition:transform .4s,box-shadow .4s,border-color .4s;transform-style:preserve-3d}.pc:hover{transform:translateY(-8px) rotateX(2deg);box-shadow:0 22px 35px var(--shadow)}.pc .img{margin:9px 9px 0;border-radius:15px;aspect-ratio:1.08}.pc .img img{transition:transform .7s}.pc:hover .img img{transform:scale(1.07)}.pc .off{box-shadow:0 5px 12px #a5552130;top:10px;left:10px;font-size:10px}.pc .hot{font-size:9px;top:12px;right:8px}.pc .bd{padding:17px 17px 18px}.pc .org{font-size:10px;letter-spacing:.2px}.pc h5{font-size:14px;line-height:1.5;margin-top:5px;min-height:3em}.pc .ds{font-size:11px;line-height:1.8;min-height:3.6em}.pc .pr b{font-size:20px;letter-spacing:-.8px}.pc .pr s{font-size:10px}.pc .pr small{font-size:10px}.b1,.b2{border-width:1px;border-radius:11px;font-size:10px;padding:10px 5px;transition:background .2s,color .2s,transform .2s}.b1:hover,.b2:hover{transform:translateY(-2px)}
.reading{margin-top:42px;margin-bottom:25px}.reading-grid{display:grid;grid-template-columns:repeat(3,1fr);gap:20px}.reading-card{border-radius:24px;overflow:hidden;background:var(--card);border:1px solid var(--line);transition:transform .3s,box-shadow .3s}.reading-card:hover{transform:translateY(-5px);box-shadow:0 16px 28px var(--shadow)}.reading-photo{height:180px;overflow:hidden;background:var(--bg2)}.reading-photo img{height:100%;width:100%;object-fit:cover;transition:transform .7s}.reading-card:hover img{transform:scale(1.06)}.reading-body{padding:22px}.reading-body h3{font-size:16px;font-weight:800;line-height:1.5;color:var(--head)}.reading-body p{font-size:11px;line-height:1.9;color:var(--muted);margin:10px 0 0}.site-note{display:flex;justify-content:space-between;gap:16px;border-top:1px solid var(--line);padding:24px 0 8px;color:var(--muted);font-size:10px}.site-note strong{color:var(--g700)}
a:focus-visible,button:focus-visible,input:focus-visible,select:focus-visible{outline:3px solid var(--orange);outline-offset:3px}
[data-theme='dark'] .story-main{background:#142d31}[data-theme='dark'] .mini-story.promo{background:#30291e}[data-theme='dark'] .mini-story.promo .kicker{color:#f5ba82}[data-theme='dark'] body{background:radial-gradient(ellipse at 95% 8%,#183c38,transparent 40%),var(--bg)}[data-theme='dark'] .pc .hot{background:#10203c;color:#ffad8f}
@keyframes leafFloat{50%{transform:translateY(-15px) rotate(-7deg)}}@keyframes sealFloat{50%{transform:translateY(-7px) rotate(-3deg)}}
@media(max-width:991px){.editorial{grid-template-columns:1fr}.story-main{min-height:300px}.story-stack{grid-template-columns:1fr 1fr}.mini-story{padding-right:90px}.mini-story img{width:75px}.side{box-shadow:none}.side a:hover{transform:none}.reading-photo{height:150px}.cat-hero:after{font-size:125px;top:60px}.catalog-intro{margin-top:25px}}
@media(max-width:575px){.bar .in{min-height:65px;gap:10px}.brand{font-size:15px}.brand i{width:35px;height:35px;font-size:22px}.bar .back{font-size:10px;padding:8px 10px}.crumb{font-size:10px;padding:18px 0}.cat-hero{padding:26px 22px;min-height:275px;border-radius:23px}.cat-hero h1{max-width:78%;font-size:30px}.cat-hero p{max-width:78%;font-size:11px}.cat-hero:after{font-size:85px;right:-10px;top:130px;opacity:.7}.story-main{padding:22px;min-height:290px}.story-copy{width:63%}.story-copy h2{font-size:25px}.story-copy p{font-size:10px}.story-visual{width:35%;right:3%}.story-visual img{height:62%;width:100%}.floating-seal{font-size:9px;padding:9px;bottom:28px;left:-10px}.story-stack{grid-template-columns:1fr}.mini-story{padding:22px 130px 22px 22px}.mini-story img{width:110px}.catalog-intro h2{font-size:21px}.catalog-intro>span{display:none}.tool{padding:12px}.tool form{width:100%;gap:8px}.tool .s{flex:1;min-width:0}.tool .s input{width:100%;min-width:0}.tool select{width:100%}.grid{gap:12px}.pc{border-radius:17px}.pc .img{margin:6px 6px 0;border-radius:12px}.pc .bd{padding:12px 10px}.pc h5{font-size:12px}.pc .ds{font-size:10px}.pc .pr{gap:4px}.pc .pr b{font-size:17px}.pc .hot{font-size:8px;padding:4px 6px;top:34px}.pc .off{font-size:9px;padding:4px 7px}.reading-grid{grid-template-columns:1fr}.reading-photo{height:210px}.site-note{flex-direction:column;gap:8px}}
@media(prefers-reduced-motion:reduce){*,*:before,*:after{animation:none!important;transition:none!important;scroll-behavior:auto!important}.pc:hover{transform:none}}
</style>
</head>
<body>

<div class="bar">
  <div class="container in">
    <a href="${ctx}/trang-chu" class="brand"><i class="bi bi-flower3"></i>Nông Sản Xanh</a>
    <a href="${ctx}/trang-chu" class="back"><i class="bi bi-arrow-left"></i> Về trang chủ</a>
  </div>
</div>

<div class="container">

  <!-- Đường dẫn -->
  <div class="crumb">
    <a href="${ctx}/trang-chu">Trang chủ</a><span>/</span>
    <a href="${ctx}/danh-muc">Danh mục</a>
    <c:if test="${not empty dm}"><span>/</span><c:out value="${dm.tenDanhMuc}"/></c:if>
  </div>

  <!-- Banner -->
  <c:choose>
    <c:when test="${not empty dm}">
      <div class="cat-hero" style="background-image:url('<c:out value="${dm.hinhAnh}"/>')">
        <div class="ic"><i class="<c:out value='${empty dm.icon ? "fa-solid fa-leaf" : dm.icon}'/>"></i></div>
        <h1><c:out value="${dm.tenDanhMuc}"/></h1>
        <p><c:out value="${dm.mota}"/></p>
        <span class="cnt"><c:out value="${empty soLuongTheoDM[dm.id] ? 0 : soLuongTheoDM[dm.id]}"/> sản phẩm</span>
      </div>
    </c:when>
    <c:otherwise>
      <div class="cat-hero">
        <div class="ic"><i class="fa-solid fa-basket-shopping"></i></div>
        <h1>Tất cả sản phẩm</h1>
        <p>Rau củ, trái cây, nấm và nông sản chế biến từ các nhà vườn liên kết.</p>
        <span class="cnt">${tongTatCa} sản phẩm</span>
      </div>
    </c:otherwise>
  </c:choose>

  <!-- Nội dung biên tập minh họa; không tạo mã giảm giá hoặc thay đổi giá bán. -->
  <section class="editorial" aria-label="Cảm hứng mua sắm">
    <article class="story-main">
      <div class="story-copy">
        <span class="kicker">Cảm hứng bữa ăn mỗi ngày</span>
        <h2>Thêm sắc xanh.<br>Thêm vị ngon.</h2>
        <p>Một chút rau lá, vài loại củ quả và trái cây yêu thích. Khám phá những nguyên liệu phù hợp để làm mới thực đơn gia đình.</p>
        <a class="story-link" href="#catalog-products">Khám phá sản phẩm <i class="bi bi-arrow-down-right" aria-hidden="true"></i></a>
      </div>
      <div class="story-visual"><img src="https://images.unsplash.com/photo-1540420773420-3366772f4999?auto=format&amp;fit=crop&amp;w=650&amp;q=80" alt="Hình ảnh minh họa cảm hứng ẩm thực" loading="lazy" onerror="this.style.display='none'"><span class="floating-seal">🥬 Góc bếp xanh</span></div>
    </article>
    <div class="story-stack">
      <article class="mini-story promo"><span class="kicker">Góc ưu đãi</span><h3>Chọn ngon, mua hợp lý</h3><p>Sản phẩm đang giảm giá sẽ hiển thị nhãn % và giá gốc ngay trên thẻ. Giá áp dụng được thể hiện trong danh sách bên dưới.</p><img src="https://images.unsplash.com/photo-1592924357228-91a4daadcfea?auto=format&amp;fit=crop&amp;w=300&amp;q=75" alt="Hình ảnh nông sản minh họa" loading="lazy" onerror="this.style.display='none'"></article>
      <article class="mini-story"><span class="kicker">Gợi ý thực đơn</span><h3>Hôm nay ăn gì?</h3><p>Thử món rau trộn, canh củ quả hoặc một đĩa trái cây cho bữa ăn thêm đa dạng.</p><img src="https://images.unsplash.com/photo-1610832958506-aa56368176cf?auto=format&amp;fit=crop&amp;w=300&amp;q=75" alt="Hình ảnh minh họa nguyên liệu cho bữa ăn" loading="lazy" onerror="this.style.display='none'"></article>
    </div>
  </section>
  <div class="catalog-intro" id="catalog-products"><div><h2>Khám phá danh mục</h2><p>Tìm món bạn thích, chọn nguyên liệu bạn cần.</p></div><span>NÔNG SẢN XANH / BỘ SƯU TẬP</span></div>

  <div class="row g-4">

    <!-- Thanh bên danh mục -->
    <div class="col-lg-3">
      <nav class="side" aria-label="Danh mục">
        <h6>Danh mục</h6>
        <a href="${ctx}/danh-muc" class="${empty ma ? 'on' : ''}">
          <i class="fa-solid fa-border-all"></i>Tất cả<span class="n">${tongTatCa}</span>
        </a>
        <c:forEach var="d" items="${danhSachDanhMuc}">
          <a href="${ctx}/danh-muc?ma=<c:out value='${d.maDanhMuc}'/>" class="${ma eq d.maDanhMuc ? 'on' : ''}">
            <i class="<c:out value='${empty d.icon ? "fa-solid fa-leaf" : d.icon}'/>"></i>
            <c:out value="${d.tenDanhMuc}"/>
            <span class="n"><c:out value="${empty soLuongTheoDM[d.id] ? 0 : soLuongTheoDM[d.id]}"/></span>
          </a>
        </c:forEach>
      </nav>
    </div>

    <!-- Nội dung -->
    <div class="col-lg-9">

      <div class="tool">
        <div class="res">Hiển thị <b>${danhSachSanPham.size()}</b> sản phẩm
          <c:if test="${not empty q}"> cho "<b><c:out value="${q}"/></b>"</c:if></div>
        <form method="get" action="${ctx}/danh-muc">
          <input type="hidden" name="ma" value="<c:out value='${ma}'/>">
          <div class="s">
            <input type="text" name="q" value="<c:out value='${q}'/>" placeholder="Tìm trong danh mục...">
            <button type="submit" aria-label="Tìm"><i class="bi bi-search"></i></button>
          </div>
          <select name="sort" onchange="this.form.submit()" aria-label="Sắp xếp">
            <option value="moi"      ${sort eq 'moi'      ? 'selected' : ''}>Mới nhất</option>
            <option value="gia-tang" ${sort eq 'gia-tang' ? 'selected' : ''}>Giá thấp đến cao</option>
            <option value="gia-giam" ${sort eq 'gia-giam' ? 'selected' : ''}>Giá cao đến thấp</option>
            <option value="ten"      ${sort eq 'ten'      ? 'selected' : ''}>Tên A - Z</option>
          </select>
        </form>
      </div>

      <c:choose>
        <c:when test="${empty danhSachSanPham}">
          <div class="empty">
            <i class="bi bi-inbox"></i>
            <p class="mt-2 mb-0">Không có sản phẩm nào phù hợp.</p>
            <a href="${ctx}/danh-muc?ma=<c:out value='${ma}'/>">Xóa bộ lọc</a>
          </div>
        </c:when>
        <c:otherwise>
          <div class="grid">
            <c:forEach var="sp" items="${danhSachSanPham}">
              <c:set var="giam" value="${not empty sp.giaGoc and sp.giaGoc gt sp.gia}" />
              <article class="pc">
                <div class="img">
                  <img src="<c:out value='${sp.hinhAnh}'/>" alt="<c:out value='${sp.ten}'/>" loading="lazy"
                       onerror="this.onerror=null;this.src='https://placehold.co/400x400/e8f5e9/2e7d32?text=No+Image'">
                  <c:if test="${giam}">
                    <span class="off">-<fmt:formatNumber value="${(1 - sp.gia / sp.giaGoc) * 100}" maxFractionDigits="0"/>%</span>
                  </c:if>
                  <c:if test="${sp.noiBat}"><span class="hot"><i class="bi bi-fire"></i> Nổi bật</span></c:if>
                  <c:if test="${sp.soLuong le 0}"><div class="out">Hết hàng</div></c:if>
                </div>
                <div class="bd">
                  <div class="org"><i class="bi bi-geo-alt"></i> <c:out value="${sp.xuatXu}"/></div>
                  <h5><c:out value="${sp.ten}"/></h5>
                  <p class="ds"><c:out value="${sp.motaNgan}"/></p>
                  <div class="pr">
                    <b><fmt:formatNumber value="${sp.gia}" type="number" groupingUsed="true"/>₫</b>
                    <c:if test="${giam}"><s><fmt:formatNumber value="${sp.giaGoc}" type="number" groupingUsed="true"/>₫</s></c:if>
                    <small>/ <c:out value="${sp.donViTinh}"/></small>
                  </div>
                  <div class="ac">
                    <a class="b1" href="${ctx}/chi-tiet?id=${sp.id}">Xem chi tiết</a>
                    <a class="b2 ${sp.soLuong le 0 ? 'dis' : ''}" href="${ctx}/thanh-toan?id=${sp.id}">Thanh toán</a>
                  </div>
                </div>
              </article>
            </c:forEach>
          </div>
        </c:otherwise>
      </c:choose>

    </div>
  </div>
</div>

<div class="container">
  <section class="reading" aria-labelledby="reading-title">
    <div class="catalog-intro"><div><span class="kicker">Chuyện nhỏ trong gian bếp</span><h2 id="reading-title">Một chút cảm hứng mỗi ngày</h2><p>Gợi ý kết hợp nguyên liệu, không phải các sản phẩm hoặc combo bán riêng.</p></div></div>
    <div class="reading-grid">
      <article class="reading-card"><div class="reading-photo"><img src="https://images.unsplash.com/photo-1540420773420-3366772f4999?auto=format&amp;fit=crop&amp;w=700&amp;q=80" alt="Ảnh minh họa ý tưởng món rau trộn" loading="lazy" onerror="this.style.display='none'"></div><div class="reading-body"><span class="kicker">01 / Rau lá &amp; củ quả</span><h3>Một tô salad, nhiều sắc màu</h3><p>Gợi ý kết hợp rau lá với cà chua và những loại củ quả bạn yêu thích. Thêm nước sốt vừa miệng để tạo nên món ăn theo phong cách riêng.</p></div></article>
      <article class="reading-card"><div class="reading-photo"><img src="https://images.unsplash.com/photo-1592924357228-91a4daadcfea?auto=format&amp;fit=crop&amp;w=700&amp;q=80" alt="Ảnh nông sản minh họa cho ý tưởng bữa cơm" loading="lazy" onerror="this.style.display='none'"></div><div class="reading-body"><span class="kicker">02 / Cảm hứng nấu ăn</span><h3>Biến tấu bữa cơm quen thuộc</h3><p>Cà chua có thể làm món sốt, nấu canh hoặc kết hợp cùng nguyên liệu sẵn có. Bắt đầu từ một nguyên liệu để nghĩ thêm những món mới cho gia đình.</p></div></article>
      <article class="reading-card"><div class="reading-photo"><img src="https://images.unsplash.com/photo-1610832958506-aa56368176cf?auto=format&amp;fit=crop&amp;w=700&amp;q=80" alt="Ảnh minh họa cảm hứng trái cây" loading="lazy" onerror="this.style.display='none'"></div><div class="reading-body"><span class="kicker">03 / Trái cây yêu thích</span><h3>Một đĩa trái cây cho giờ nghỉ</h3><p>Chọn những loại trái cây hợp khẩu vị, kết hợp màu sắc và cách bày trí để tạo một góc thưởng thức nhỏ sau bữa ăn hoặc trong giờ nghỉ.</p></div></article>
    </div>
  </section>
  <footer class="site-note"><span><strong>Nông Sản Xanh</strong> · Cảm hứng cho căn bếp mỗi ngày</span><span>Hình ảnh trong phần giới thiệu mang tính minh họa. Giá bán xem tại từng sản phẩm.</span></footer>
</div>
<div style="height:40px"></div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<jsp:include page="/common/chill-music.jsp" />
</body>
</html>
