<%@page import="java.util.*"%>
<%@page import="model.Book"%>
<%@page import="dao.BookDAO"%>
<%@page import="model.User"%>
<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Kết quả tìm kiếm - BetaBook</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/search.css">
    <style>
        body { background-color: #f8f9fa; }
        .card-img-top {
            width: 100%;
            height: 280px;
            object-fit: contain;
            padding: 10px;
            background-color: #fff;
            border-bottom: 1px solid #eee;
        }
        .no-result {
            text-align: center;
            padding: 50px;
            background: white;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
        }
        .book-title-link {
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
            height: 3em; 
        }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm mb-4">
  <div class="container">
      <a class="navbar-brand fw-bold text-warning" href="${pageContext.request.contextPath}/index.jsp">📚 BetaBook</a>
      <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
          <span class="navbar-toggler-icon"></span>
      </button>
      <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
          <ul class="navbar-nav align-items-center">
              <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/category.jsp">Danh mục</a></li>
              <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/contact.jsp">Liên hệ</a></li>
              <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/cart/cart.jsp"><i class="fas fa-shopping-cart me-1"></i>Giỏ hàng</a></li>
          </ul>
      </div>
  </div>
</nav>

<div class="container my-5">
    <%
        String keyword = request.getParameter("keyword");
        if(keyword == null) keyword = "";
        
        BookDAO dao = new BookDAO();
        List<Book> result = dao.searchBooks(keyword);
    %>

    <h3 class="text-center mb-4">
        🔍 Kết quả tìm kiếm cho: <span class="text-warning">"<%= keyword %>"</span>
    </h3>

    <% if (result != null && !result.isEmpty()) { %>
        <div class="row">
        <% for (Book b : result) { 
             // Lấy tồn kho để kiểm tra
             int stock = (b.getStock() != null) ? b.getStock() : 0;
        %>
            <div class="col-md-4 col-lg-3 mb-4">
                <div class="card h-100 shadow-sm border-0">
                    
                    <a href="${pageContext.request.contextPath}/book/detail.jsp?id=<%= b.getId() %>">
                        <img src="${pageContext.request.contextPath}/images/<%= b.getImage() %>" 
                             class="card-img-top" 
                             alt="<%= b.getTitle() %>"
                             onerror="this.src='https://via.placeholder.com/300x400?text=No+Image'">
                    </a>

                    <div class="card-body text-center d-flex flex-column">
                        <h6 class="fw-bold book-title-link">
                            <a href="${pageContext.request.contextPath}/book/detail.jsp?id=<%= b.getId() %>" class="text-decoration-none text-dark">
                                <%= b.getTitle() %>
                            </a>
                        </h6>
                        <p class="text-muted mb-1 small">Tác giả: <%= b.getAuthor() %></p>
                        
                        <p class="fw-bold text-danger mb-3"><%= String.format("%,.0f", b.getPrice()) %>₫</p>
                        
                        <div class="mt-auto">
                            <% if (stock > 0) { %>
                                <form onsubmit="addToCartAJAX(event, this)" action="${pageContext.request.contextPath}/cart/addToCart.jsp" method="get">
                                    <input type="hidden" name="id" value="<%= b.getId() %>">
                                    <input type="hidden" name="title" value="<%= b.getTitle() %>">
                                    <input type="hidden" name="price" value="<%= b.getPrice() %>">
                                    <input type="hidden" name="quantity" value="1">
                                    <input type="hidden" name="author" value="<%= b.getAuthor() %>">
                                    <input type="hidden" name="image" value="<%= b.getImage() %>">
                                    
                                    <input type="hidden" name="ajax" value="true">

                                    <div class="d-grid gap-2">
                                        <button class="btn btn-warning text-white btn-sm">
                                            <i class="fas fa-cart-plus"></i> Thêm vào giỏ
                                        </button>
                                        <a href="javascript:void(0)" 
                                           onclick="handleBuyNow(<%= stock %>, '${pageContext.request.contextPath}/cart/buyNow.jsp?id=<%= b.getId() %>&title=<%= b.getTitle() %>&price=<%= b.getPrice() %>&quantity=1')"
                                           class="btn btn-outline-success btn-sm">
                                           <i class="fas fa-bolt"></i> Mua ngay
                                        </a>
                                    </div>
                                </form>
                            <% } else { %>
                                <div class="d-grid gap-2">
                                    <button class="btn btn-secondary btn-sm disabled" disabled>
                                        <i class="fas fa-ban"></i> Hết hàng
                                    </button>
                                </div>
                            <% } %>
                        </div>
                    </div>
                </div>
            </div>
        <% } %>
        </div>
    <% } else { %>
        <div class="no-result">
            <img src="https://cdn-icons-png.flaticon.com/512/6134/6134065.png" width="80" class="mb-3 opacity-50">
            <h5 class="text-muted">Rất tiếc, không tìm thấy cuốn sách nào!</h5>
            <p>Hãy thử tìm kiếm với từ khóa khác hoặc xem danh mục sách.</p>
            <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-primary mt-3">Về trang chủ</a>
        </div>
    <% } %>
</div>

<div class="toast-container position-fixed bottom-0 end-0 p-3" style="z-index: 9999">
  <div id="cartToast" class="toast align-items-center text-white bg-success border-0" role="alert" aria-live="assertive" aria-atomic="true">
    <div class="d-flex">
      <div class="toast-body fw-bold"><i class="fas fa-check-circle me-2"></i> Đã thêm sách vào giỏ hàng!</div>
      <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast" aria-label="Close"></button>
    </div>
  </div>
  <div id="errorToast" class="toast align-items-center text-white bg-danger border-0" role="alert" aria-live="assertive" aria-atomic="true">
    <div class="d-flex">
      <div class="toast-body fw-bold" id="errorToastMsg"><i class="fas fa-exclamation-circle me-2"></i> Lỗi!</div>
      <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast" aria-label="Close"></button>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>
function handleBuyNow(stock, url) {
    if (stock <= 0) {
        alert("⚠️ Xin lỗi! Sản phẩm này tạm thời hết hàng.");
    } else {
        window.location.href = url;
    }
}

function addToCartAJAX(event, form) {
    event.preventDefault(); 

    const formData = new URLSearchParams(new FormData(form)).toString();
    const url = form.action + "?" + formData;

    fetch(url)
        .then(response => response.text())
        .then(data => {
            const msg = data.trim();
            
            if (msg === 'login_required') {
                window.location.href = '${pageContext.request.contextPath}/account/login.jsp';
            } else if (msg === 'success') {
                const toastEl = document.getElementById('cartToast');
                const toast = new bootstrap.Toast(toastEl);
                toast.show();
            } else if (msg.startsWith('error_stock')) {
                const stock = msg.split(':')[1];
                document.getElementById('errorToastMsg').innerText = "Hết hàng! Chỉ còn " + stock + " cuốn.";
                const toastEl = document.getElementById('errorToast');
                const toast = new bootstrap.Toast(toastEl);
                toast.show();
            }
        })
        .catch(err => console.error('Lỗi:', err));
}
</script>

</body>
</html>