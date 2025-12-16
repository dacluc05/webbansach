<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="model.Book"%>
<%@page import="dao.BookDAO"%>
<%@page import="model.User"%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Chi tiết sản phẩm - BetaBook</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    
    <style>
        body { background-color: #f8f9fa; }
        .product-img {
            max-height: 500px;
            width: 100%;
            object-fit: contain;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            background: white;
            padding: 20px;
        }
        .product-info {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
        }
        .price-tag {
            color: #dc3545;
            font-size: 2rem;
            font-weight: bold;
        }
        .description-box {
            white-space: pre-line;
            color: #555;
            line-height: 1.6;
        }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm mb-4">
  <div class="container">
    <a class="navbar-brand fw-bold text-warning" href="${pageContext.request.contextPath}/index.jsp">📚 BetaBook</a>
    <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-outline-secondary btn-sm">
        <i class="fas fa-arrow-left"></i> Quay lại trang chủ
    </a>
  </div>
</nav>

<%
    String idRaw = request.getParameter("id");
    if(idRaw == null || idRaw.isEmpty()){
%>
    <div class="container text-center mt-5"><h3>🚫 Không tìm thấy sản phẩm!</h3></div>
<%
        return;
    }

    int id = Integer.parseInt(idRaw);
    BookDAO dao = new BookDAO();
    Book b = dao.getBookById(id);

    if(b == null){
%>
    <div class="container text-center mt-5"><h3>🚫 Sách này không tồn tại.</h3></div>
<%
        return;
    }
%>

<div class="container">
    <div class="row">
        <div class="col-md-5 mb-4">
            <img src="${pageContext.request.contextPath}/images/<%= b.getImage() %>" 
                 class="product-img" 
                 alt="<%= b.getTitle() %>"
                 onerror="this.src='https://via.placeholder.com/400x600?text=No+Image'">
        </div>

        <div class="col-md-7">
            <div class="product-info h-100">
                <span class="badge bg-warning text-dark mb-2">Sách bán chạy</span>
                <h2 class="fw-bold"><%= b.getTitle() %></h2>
                <p class="text-muted fs-5">Tác giả: <strong><%= b.getAuthor() %></strong></p>
                
                <hr>
                
                <div class="mb-3">
                    <span class="text-muted text-decoration-line-through me-2">
                        <%= String.format("%,.0f", b.getPrice() * 1.2) %> đ
                    </span>
                    <span class="price-tag"><%= String.format("%,.0f", b.getPrice()) %> đ</span>
                </div>

                <div class="mb-4">
                    <strong class="d-block mb-2">Mô tả sản phẩm:</strong>
                    <p class="description-box">
                        <%= (b.getDescription() != null && !b.getDescription().isEmpty()) 
                            ? b.getDescription() 
                            : "Đang cập nhật nội dung cho cuốn sách này..." %>
                    </p>
                </div>

                <% if (b.getQuantity() > 0) { %>
                    <p class="text-success fw-bold"><i class="fas fa-check-circle"></i> Còn hàng (Kho: <%= b.getQuantity() %>)</p>
                <% } else { %>
                    <p class="text-danger fw-bold fs-5"><i class="fas fa-times-circle"></i> HẾT HÀNG</p>
                <% } %>

                <hr>

                <form action="${pageContext.request.contextPath}/cart/addToCart.jsp" method="get">
                    <input type="hidden" name="id" value="<%= b.getId() %>">
                    <input type="hidden" name="title" value="<%= b.getTitle() %>">
                    <input type="hidden" name="price" value="<%= b.getPrice() %>">
                    <input type="hidden" name="author" value="<%= b.getAuthor() %>">
                    <input type="hidden" name="image" value="<%= b.getImage() %>">

                    <% if (b.getQuantity() > 0) { %>
                        <div class="d-flex align-items-center mb-4">
                            <strong class="me-3">Số lượng:</strong>
                            <input type="number" name="quantity" class="form-control text-center" value="1" min="1" max="<%= b.getQuantity() %>" style="width: 80px;">
                        </div>

                        <div class="d-grid gap-2 d-md-block">
                            <button type="submit" class="btn btn-warning btn-lg text-white px-4">
                                <i class="fas fa-cart-plus"></i> Thêm vào giỏ
                            </button>
                            <a href="${pageContext.request.contextPath}/cart/buyNow.jsp?id=<%= b.getId() %>&title=<%= b.getTitle() %>&price=<%= b.getPrice() %>&quantity=1" 
                               class="btn btn-outline-danger btn-lg px-4">
                                Mua ngay
                            </a>
                        </div>
                    <% } else { %>
                        <button type="button" class="btn btn-secondary btn-lg w-100" disabled>
                            <i class="fas fa-ban"></i> Tạm hết hàng
                        </button>
                    <% } %>
                </form>
            </div>
        </div>
    </div>
</div>

<footer class="text-center py-4 text-muted mt-auto">
    &copy; 2025 BetaBook Project
</footer>

</body>
</html>