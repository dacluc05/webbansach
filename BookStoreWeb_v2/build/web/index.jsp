<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="model.User"%>
<%@page import="java.util.List"%>
<%@page import="model.Book"%>
<%@page import="dao.BookDAO"%>
<%@page import="dao.CategoryDAO"%>
<%@page import="model.Category"%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>BetaBook - Trang chủ</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    
    <style>
        .card-img-top {
            width: 100%;
            height: 280px; 
            object-fit: contain;
            padding: 10px;
            background-color: #fff;
            border-bottom: 1px solid #eee;
        }
        .book-title-link {
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
            height: 3em; 
        }
        @media (max-width: 768px) {
            .hero-img { height: 250px !important; object-fit: cover; }
        }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg main-navbar shadow-sm sticky-top"> 
  <div class="container-fluid px-3">
    <a class="navbar-brand fw-bold text-white me-lg-4" href="${pageContext.request.contextPath}/index.jsp">
      📚 BetaBook
    </a>
    <button class="navbar-toggler bg-light" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="navbarNav">
        <div class="dropdown me-lg-4 mb-2 mb-lg-0 mt-2 mt-lg-0">
          <button class="btn btn-light fw-semibold dropdown-toggle w-100 w-lg-auto px-3" type="button" id="categoryDropdown" data-bs-toggle="dropdown">
            <i class="fas fa-list me-1"></i> Danh mục
          </button>
          <ul class="dropdown-menu shadow border-0 w-100">
            <%
              dao.CategoryDAO cdao = new dao.CategoryDAO();
              List<model.Category> cList = cdao.getAllCategories();
              if(cList != null) {
                for (model.Category c : cList) {
            %>
              <li><a class="dropdown-item" href="${pageContext.request.contextPath}/category.jsp?cid=<%= c.getId() %>"><%= c.getName() %></a></li>
            <% } } %>
          </ul>
        </div>
        <form action="${pageContext.request.contextPath}/search.jsp" method="get" class="d-flex flex-grow-1 mx-lg-4 my-2 my-lg-0">
          <div class="input-group">
              <input class="form-control" type="text" name="keyword" placeholder="Tìm kiếm sách, tác giả..." required>
              <button class="btn btn-light text-warning fw-bold" type="submit"><i class="fas fa-search"></i></button>
          </div>
        </form>
        <ul class="navbar-nav align-items-lg-center mt-2 mt-lg-0">
          <% model.User user = (model.User) session.getAttribute("user");
             if (user == null) { %>
            <li class="nav-item mb-1 mb-lg-0 me-lg-2"><a class="nav-link text-white fw-semibold" href="${pageContext.request.contextPath}/account/login.jsp"><i class="fas fa-user me-1"></i> <span class="d-lg-none ms-1">Đăng nhập</span></a></li>
            <li class="nav-item"><a class="nav-link text-white fw-semibold" href="${pageContext.request.contextPath}/account/register.jsp"><i class="fas fa-user-plus me-1"></i> <span class="d-lg-none ms-1">Đăng ký</span></a></li>
          <% } else { %>
            <li class="nav-item me-lg-3 mb-1 mb-lg-0"><span class="nav-link text-white fw-bold">👋 <%= user.getFullname() %></span></li>
            <li class="nav-item mb-1 mb-lg-0 me-lg-2"><a class="nav-link text-white fw-semibold position-relative" href="${pageContext.request.contextPath}/cart/cart.jsp"><i class="fas fa-shopping-cart fa-lg"></i> <span class="d-lg-none ms-2">Giỏ hàng</span></a></li>
            <li class="nav-item"><a class="nav-link text-warning fw-bold" href="${pageContext.request.contextPath}/account/logout.jsp"><i class="fas fa-sign-out-alt"></i> <span class="d-lg-none ms-2">Thoát</span></a></li>
            <li class="nav-item mb-1 mb-lg-0 me-lg-2">
    <a class="nav-link text-white fw-semibold" href="${pageContext.request.contextPath}/account/myOrders.jsp">
        <i class="fas fa-file-invoice"></i> Đơn hàng
    </a>
</li>
            <% } %>
        </ul>
    </div>
  </div>
</nav>

<div id="heroCarousel" class="carousel slide" data-bs-ride="carousel" data-bs-interval="4000">
  <div class="carousel-indicators">
    <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="0" class="active"></button>
    <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="1"></button>
    <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="2"></button>
  </div>
  <div class="carousel-inner">
    <div class="carousel-item active"><img src="https://images.unsplash.com/photo-1512820790803-83ca734da794?w=1600&q=80" class="d-block w-100 hero-img" alt="Bookstore 1"></div>
    <div class="carousel-item"><img src="https://images.unsplash.com/photo-1524995997946-a1c2e315a42f?w=1600&q=80" class="d-block w-100 hero-img" alt="Bookstore 2"></div>
    <div class="carousel-item"><img src="https://images.unsplash.com/photo-1519681393784-d120267933ba?w=1600&q=80" class="d-block w-100 hero-img" alt="Bookstore 3"></div>
  </div>
  <button class="carousel-control-prev" type="button" data-bs-target="#heroCarousel" data-bs-slide="prev"><span class="carousel-control-prev-icon"></span></button>
  <button class="carousel-control-next" type="button" data-bs-target="#heroCarousel" data-bs-slide="next"><span class="carousel-control-next-icon"></span></button>

  <div class="carousel-caption d-flex flex-column justify-content-center align-items-center text-center">
      <h1 class="fw-bold display-5 text-white shadow-text mb-3">Chào mừng đến với <span class="text-warning">BetaBook</span></h1>
      <p class="lead text-light">Khám phá tri thức – Nâng tầm bản thân mỗi ngày</p>
  </div>
</div>

<%
    BookDAO dao = new BookDAO();
    List<Book> list = dao.getTopBooks(6);
%>

<div class="container my-5 px-3">
    <h2 class="text-center fw-bold mb-4 text-warning">📚 Sách nổi bật</h2>
    <div class="row justify-content-center">
        <% if (list != null && !list.isEmpty()) {
            for (Book b : list) { 
               // Lấy tồn kho
               int currentStock = (b.getStock() != null) ? b.getStock() : 0;
        %>
        <div class="col-lg-4 col-md-6 col-sm-12 mb-4">
          <div class="card book-card shadow-sm border-0 h-100">
            
            <a href="${pageContext.request.contextPath}/book/detail.jsp?id=<%= b.getId() %>">
              <img src="${pageContext.request.contextPath}/images/<%= b.getImage() %>" class="card-img-top" alt="<%= b.getTitle() %>">
            </a>

            <div class="card-body text-center d-flex flex-column">
              <h5 class="card-title fw-bold book-title-link">
                <a href="${pageContext.request.contextPath}/book/detail.jsp?id=<%= b.getId() %>" class="text-decoration-none text-dark hover-text-warning"><%= b.getTitle() %></a>
              </h5>
              <p class="text-muted mb-1 small">Tác giả: <%= b.getAuthor() %></p>
              
              <p class="fw-bold text-danger mb-3"><%= String.format("%,.0f", b.getPrice()) %> VND</p>

              <div class="mt-auto">
                  <form onsubmit="addToCartAJAX(event, this)" action="${pageContext.request.contextPath}/cart/addToCart.jsp" method="get">
                    <input type="hidden" name="id" value="<%= b.getId() %>">
                    <input type="hidden" name="title" value="<%= b.getTitle() %>">
                    <input type="hidden" name="price" value="<%= b.getPrice() %>">
                    <input type="hidden" name="author" value="<%= b.getAuthor() %>">
                    <input type="hidden" name="image" value="<%= b.getImage() %>">
                    <input type="hidden" name="quantity" value="1">
                    <input type="hidden" name="ajax" value="true">

                    <div class="d-grid gap-2">
                        <% if (currentStock > 0) { %>
                            <button type="submit" class="btn btn-warning text-white">
                                <i class="fas fa-cart-plus"></i> Thêm vào giỏ
                            </button>
                            <a href="javascript:void(0)" 
                               onclick="handleBuyNow(<%= currentStock %>, '${pageContext.request.contextPath}/cart/buyNow.jsp?id=<%= b.getId() %>&title=<%= b.getTitle() %>&price=<%= b.getPrice() %>&quantity=1')"
                               class="btn btn-outline-success">
                               <i class="fas fa-bolt"></i> Mua ngay
                            </a>
                        <% } else { %>
                            <button type="button" class="btn btn-secondary disabled" disabled>
                                <i class="fas fa-ban"></i> Tạm hết hàng
                            </button>
                        <% } %>
                    </div>
                  </form>
              </div>
            </div>
          </div>
        </div>
        <%  } } else { %>
            <div class="col-12 text-center"><p class="text-muted">Chưa có sách nào.</p></div>
        <% } %>
    </div>
</div>

<div class="container my-5 py-5 inspiration-section px-3">
  <h2 class="text-center fw-bold mb-5 text-primary">🌟 Truyền cảm hứng đọc sách</h2>
  <div class="row g-4 justify-content-center">
    <div class="col-lg-4 col-md-6">
      <div class="card shadow-sm border-0 h-100">
        <div class="card-body d-flex flex-column text-center p-4">
          <img src="https://upload.wikimedia.org/wikipedia/commons/a/a8/Bill_Gates_2017_%28cropped%29.jpg" class="rounded-circle mx-auto mb-3" width="120" height="120" style="object-fit: cover; border: 3px solid orange;">
          <blockquote class="blockquote mb-4"><p class="fst-italic small">"Đọc sách là cách tốt nhất để mở rộng thế giới của bạn mà không cần rời khỏi chỗ ngồi."</p></blockquote>
          <div class="mt-auto bg-warning text-white py-3 w-100 rounded">— Bill Gates</div>
        </div>
      </div>
    </div>
    <div class="col-lg-4 col-md-6">
      <div class="card shadow-sm border-0 h-100">
        <div class="card-body d-flex flex-column text-center p-4">
          <img src="https://upload.wikimedia.org/wikipedia/commons/thumb/d/dc/Steve_Jobs_Headshot_2010-CROP_%28cropped_2%29.jpg/800px-Steve_Jobs_Headshot_2010-CROP_%28cropped_2%29.jpg" class="rounded-circle mx-auto mb-3" width="120" height="120" style="object-fit: cover; border: 3px solid orange;">
          <blockquote class="blockquote mb-4"><p class="fst-italic small">"Sách giúp bạn kết nối các ý tưởng và sáng tạo ra điều chưa từng có."</p></blockquote>
          <div class="mt-auto bg-warning text-white py-3 w-100 rounded">— Steve Jobs</div>
        </div>
      </div>
    </div>
    <div class="col-lg-4 col-md-6">
      <div class="card shadow-sm border-0 h-100">
        <div class="card-body d-flex flex-column text-center p-4">
          <img src="https://upload.wikimedia.org/wikipedia/commons/3/34/Elon_Musk_Royal_Society_%28crop2%29.jpg" class="rounded-circle mx-auto mb-3" width="120" height="120" style="object-fit: cover; border: 3px solid orange;">
          <blockquote class="blockquote mb-4"><p class="fst-italic small">"Tôi đọc rất nhiều sách để học cách giải quyết những vấn đề lớn nhất của nhân loại."</p></blockquote>
          <div class="mt-auto bg-warning text-white py-3 w-100 rounded">— Elon Musk</div>
        </div>
      </div>
    </div>
  </div>
</div>

<footer class="text-center text-white py-4 mt-4" style="background-color: orange;">
    <div class="container px-3">
        <h5 class="fw-bold mb-3">📚 BetaBook</h5>
        <p class="mb-3">Nơi tri thức kết nối cảm hứng – Cùng bạn khám phá thế giới qua từng trang sách</p>
        <p class="small mb-0">© 2025 BetaBook. All rights reserved.</p>
    </div>
</footer>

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
// Hàm mua ngay
function handleBuyNow(stock, url) {
    if (stock <= 0) {
        alert("⚠️ Xin lỗi! Sản phẩm này tạm thời hết hàng.");
    } else {
        window.location.href = url;
    }
}

// Hàm thêm giỏ hàng (Đã xóa alert login)
function addToCartAJAX(event, form) {
    event.preventDefault(); 

    const formData = new URLSearchParams(new FormData(form)).toString();
    const url = form.action + "?" + formData;

    fetch(url)
        .then(response => response.text())
        .then(data => {
            const msg = data.trim();
            
            if (msg === 'login_required') {
                // 👉 CHUYỂN TRANG LUÔN, KHÔNG ALERT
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