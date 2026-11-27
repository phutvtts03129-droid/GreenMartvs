<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Tìm kiếm sản phẩm - Nông Sản Xanh</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Be+Vietnam+Pro:wght@400;500;600;700;800&display=swap" rel="stylesheet">

<style>
body { font-family: 'Be Vietnam Pro', sans-serif; background: #fbfdf6; color: #1f2d24; }
.heart { cursor: pointer; border: none; background: transparent; color: #ccc; font-size: 1.5rem; transition: color 0.2s; }
.heart.on { color: #e53935; }
.product-card { background: #fff; border: 1px solid #e0ecdc; border-radius: 16px; padding: 15px; margin-bottom: 20px; box-shadow: 0 4px 12px rgba(20,83,45,0.08); }
</style>
</head>
<body>

<div class="container my-5">
    <h2 class="fw-bold mb-4">Kết quả tìm kiếm cho từ khóa: "<span class="text-success"><c:out value="${tuKhoa}"/></span>"</h2>

    <div class="row">
        <c:choose>
            <c:when test="${not empty danhSachSanPham}">
                <c:forEach var="sp" items="${danhSachSanPham}">
                    <div class="col-md-3 mb-4">
                        <div class="product-card h-100 d-flex flex-column">
                            <div class="position-relative">
                                <img src="${sp.hinhAnh}" class="img-fluid rounded mb-3" alt="${sp.ten}" style="height: 180px; width: 100%; object-fit: cover;" onerror="this.src='https://via.placeholder.com/150'">
                                <!-- Nút yêu thích trái tim -->
                                <button class="heart position-absolute top-0 end-0 m-2" 
                                        data-id="${sp.id}" 
                                        data-name="${sp.ten}" 
                                        data-price="${sp.gia}" 
                                        data-image="${sp.hinhAnh}" 
                                        data-url="${ctx}/chi-tiet?id=${sp.id}">
                                    <i class="bi bi-heart-fill"></i>
                                </button>
                            </div>
                            <h5 class="fw-bold text-dark"><c:out value="${sp.ten}"/></h5>
                            <p class="text-danger fw-bold fs-5 mb-3">
                                <fmt:formatNumber value="${sp.gia}" type="number" groupingUsed="true"/>₫
                            </p>
                            <a href="${ctx}/chi-tiet?id=${sp.id}" class="btn btn-success mt-auto rounded-pill">Xem chi tiết</a>
                        </div>
                    </div>
                </c:forEach>
            </c:when>
            <c:otherwise>
                <div class="col-12 text-center py-5">
                    <p class="text-muted fs-5">Không tìm thấy sản phẩm nào phù hợp với từ khóa của bạn.</p>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<!-- Script xử lý lưu danh sách yêu thích vào localStorage -->
<script>
document.addEventListener("DOMContentLoaded", function() {
    var favs = JSON.parse(localStorage.getItem('favs') || '[]');

    document.querySelectorAll('.heart').forEach(function(h) {
        var id = h.dataset.id;

        h.classList.toggle('on', favs.some(function(sp) {
            return String(sp.id) === String(id);
        }));

        h.addEventListener('click', function(e) {
            e.preventDefault();
            var index = favs.findIndex(function(sp) {
                return String(sp.id) === String(id);
            });

            if (index > -1) {
                favs.splice(index, 1);
                alert('Đã bỏ khỏi yêu thích');
            } else {
                favs.push({
                    id: id,
                    ten: h.dataset.name,
                    gia: h.dataset.price,
                    hinhAnh: h.dataset.image,
                    url: h.dataset.url
                });
                alert('Đã thêm vào yêu thích');
            }

            localStorage.setItem('favs', JSON.stringify(favs));

            document.querySelectorAll('.heart').forEach(function(btn) {
                btn.classList.toggle('on', favs.some(function(sp) {
                    return String(sp.id) === String(btn.dataset.id);
                }));
            });
        });
    });
});
</script>
</body>
</html>