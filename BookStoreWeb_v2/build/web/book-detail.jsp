<%@ page import="dao.BookDAO, model.Book" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    int id = Integer.parseInt(request.getParameter("id"));
    BookDAO dao = new BookDAO();
    Book book = dao.getBookById(id);
%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title><%= book.getTitle() %> - Chi tiết sách</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link rel="stylesheet" href="css/style.css">
</head>
<body class="bg-light">

<!-- 🔸 Navbar -->
<nav class="navbar navbar-expand-lg main-navbar shadow-sm fixed-top">
  <div class="container-fluid">
    <a class="navbar-brand fw-bold text-white" href="index.jsp">📚 BetaBook</a>
    <a href="cart/cart.jsp" class="btn btn-light ms-auto">
      <i class="fas fa-shopping-cart text-warning"></i> Giỏ hàng
    </a>
  </div>
</nav>

<!-- 🔹 Nội dung chi tiết -->
<div class="container py-5 mt-5">
  <a href="index.jsp" class="btn btn-outline-secondary mb-4 shadow-sm">
    ← Quay lại trang chủ
  </a>

  <div class="row align-items-start bg-white rounded-4 shadow p-4">
    <div class="col-md-5 text-center">
      <img src="<%= book.getImage() %>" alt="<%= book.getTitle() %>" class="img-fluid rounded-4 shadow-sm book-detail-img">
    </div>

    <div class="col-md-7 mt-4 mt-md-0">
      <h2 class="fw-bold mb-2 text-dark"><%= book.getTitle() %></h2>
      <p class="text-muted mb-1 fs-6"><i class="fas fa-user-pen me-1"></i> Tác giả: <%= book.getAuthor() %></p>
      <h4 class="text-danger fw-bold mb-4"><%= String.format("%,.0f", book.getPrice()) %> VND</h4>

      <p class="text-secondary mb-4">
        Một đoạn mô tả ngắn về quyển sách này có thể được thêm tại đây.  
        Cuốn sách mang lại giá trị tri thức, cảm xúc và nguồn cảm hứng bất tận cho người đọc.
      </p>

      <form action="cart/addToCart.jsp" method="get" class="d-flex flex-column flex-sm-row align-items-center">
        <input type="hidden" name="id" value="<%= book.getId() %>">
        <input type="hidden" name="title" value="<%= book.getTitle() %>">
        <input type="hidden" name="price" value="<%= book.getPrice() %>">

        <div class="d-flex align-items-center me-sm-3 mb-3 mb-sm-0">
          <label class="me-2 fw-semibold">Số lượng:</label>
          <input type="number" name="quantity" value="1" min="1" class="form-control form-control-sm" style="width:80px;">
        </div>

        <button type="submit" class="btn btn-warning text-white fw-semibold px-4 me-sm-3 shadow-sm">
          <i class="fas fa-cart-plus me-1"></i> Thêm vào giỏ hàng
        </button>

        <a href="cart/buyNow.jsp?id=<%= book.getId() %>&title=<%= book.getTitle() %>&price=<%= book.getPrice() %>&quantity=1"
           class="btn btn-success fw-semibold px-4 shadow-sm">
          <i class="fas fa-bolt me-1"></i> Mua ngay
        </a>
      </form>
    </div>
  </div>
</div>

<!-- 🔸 Footer -->
<footer class="text-center text-white py-4 mt-5 footer-gradient">
  <div class="container">
    <h5 class="fw-bold mb-3">📚 BetaBook</h5>
    <p class="mb-4">Nơi tri thức kết nối cảm hứng – Cùng bạn khám phá thế giới qua từng trang sách</p>
    <div class="mb-3">
      <a href="#" class="text-white mx-2 fs-4"><i class="fab fa-facebook"></i></a>
      <a href="#" class="text-white mx-2 fs-4"><i class="fab fa-instagram"></i></a>
      <a href="#" class="text-white mx-2 fs-4"><i class="fab fa-youtube"></i></a>
      <a href="#" class="text-white mx-2 fs-4"><i class="fab fa-tiktok"></i></a>
    </div>
    <p class="small mb-0">© 2025 BetaBook. All rights reserved.</p>
  </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
