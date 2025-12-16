<%@page import="model.Book"%>
<%@page import="model.Category"%>
<%@page import="dao.BookDAO"%>
<%@page import="dao.CategoryDAO"%>
<%@page import="model.User"%>
<%@page import="java.util.*"%>
<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <title>Danh mục sách - BetaBook</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
  
  <style>
      .card-img-top {
          width: 100%; height: 280px; object-fit: contain;
          padding: 10px; background-color: #fff; border-bottom: 1px solid #eee;
      }
      .book-card:hover { transform: translateY(-5px); transition: 0.3s; box-shadow: 0 10px 20px rgba(0,0,0,0.1) !important; }
      .list-group-item.active { background-color: #ffc107; border-color: #ffc107; color: #000; font-weight: bold; }
  </style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm mb-4">
  <div class="container">
      <a class="navbar-brand text-warning fw-bold fs-3" href="${pageContext.request.contextPath}/index.jsp">📚 BetaBook</a>
      <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"><span class="navbar-toggler-icon"></span></button>
      <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
          <ul class="navbar-nav align-items-center">
              <li class="nav-item"><a class="nav-link active fw-semibold" href="${pageContext.request.contextPath}/category.jsp">Danh mục sách</a></li>
              <% User user = (User) session.getAttribute("user");
                 if (user == null) { %>
                  <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/account/login.jsp">Đăng nhập</a></li>
                  <li class="nav-item"><a class="btn btn-warning text-white btn-sm ms-2" href="${pageContext.request.contextPath}/account/register.jsp">Đăng ký</a></li>
              <% } else { %>
                  <li class="nav-item me-3"><span class="nav-link fw-bold text-dark">👋 Xin chào, <%= user.getFullname() %></span></li>
                  <li class="nav-item"><a class="nav-link position-relative mx-2" href="${pageContext.request.contextPath}/cart/cart.jsp"><i class="fas fa-shopping-cart fa-lg text-warning"></i></a></li>
                  <li class="nav-item"><a class="nav-link text-danger" href="${pageContext.request.contextPath}/account/logout.jsp"><i class="fas fa-sign-out-alt"></i></a></li>
              <% } %>
          </ul>
      </div>
  </div>
</nav>

<div class="container my-5">
  <div class="row">
    <div class="col-md-3 mb-4">
      <div class="card border-0 shadow-sm">
          <div class="card-header bg-warning text-white fw-bold"><i class="fas fa-list"></i> Thể loại sách</div>
          <ul class="list-group list-group-flush">
            <li class="list-group-item"><a href="${pageContext.request.contextPath}/category.jsp" class="text-decoration-none text-dark d-block">Tất cả sách</a></li>
            <%
              String cidParam = request.getParameter("cid");
              int currentCid = (cidParam != null && !cidParam.isEmpty()) ? Integer.parseInt(cidParam) : 0;
              CategoryDAO cdao = new CategoryDAO();
              List<Category> cList = cdao.getAllCategories();
              if(cList != null) {
                  for (Category c : cList) {
                      String activeClass = (c.getId() == currentCid) ? "active" : "";
            %>
              <li class="list-group-item <%= activeClass %>">
                <a href="${pageContext.request.contextPath}/category.jsp?cid=<%=c.getId()%>" class="text-decoration-none d-block text-dark"><%=c.getName()%></a>
              </li>
            <% } } %>
          </ul>
      </div>
    </div>

    <div class="col-md-9">
        <h2 class="fw-bold text-warning mb-4 border-bottom pb-2">
            <% if(currentCid == 0) { out.print("📖 Tất cả sách"); } else { out.print("📖 Sách theo danh mục"); } %>
        </h2>
        
        <div class="row">
        <%
          BookDAO bdao = new BookDAO();
          List<Book> books = (currentCid > 0) ? bdao.getBooksByCategory(currentCid) : bdao.getAllBooks();

          if (books != null && !books.isEmpty()) {
              for (Book b : books) {
                  int stock = (b.getStock() != null) ? b.getStock() : 0;
        %>
          <div class="col-lg-4 col-md-6 mb-4">
            <div class="card book-card shadow-sm border-0 h-100">
              <a href="${pageContext.request.contextPath}/book/detail.jsp?id=<%= b.getId() %>">
                <img src="${pageContext.request.contextPath}/images/<%= b.getImage() %>" class="card-img-top" alt="<%= b.getTitle() %>" onerror="this.src='https://via.placeholder.com/300x400?text=No+Image'">
              </a>

              <div class="card-body d-flex flex-column text-center">
                <h6 class="fw-bold mt-2" style="height: 3em; overflow: hidden;">
                  <a href="${pageContext.request.contextPath}/book/detail.jsp?id=<%= b.getId() %>" class="text-decoration-none text-dark hover-text-warning"><%= b.getTitle() %></a>
                </h6>
                <p class="text-muted small mb-1">Tác giả: <%= b.getAuthor() %></p>
                <h5 class="fw-bold text-danger mb-3"><%=String.format("%,.0f", b.getPrice())%> đ</h5>

                <div class="mt-auto">
                    <% if (stock > 0) { %>
                        <form onsubmit="addToCartAJAX(event, this)" action="${pageContext.request.contextPath}/cart/addToCart.jsp" method="get" class="mb-2">
                          <input type="hidden" name="id" value="<%= b.getId() %>">
                          <input type="hidden" name="title" value="<%= b.getTitle() %>">
                          <input type="hidden" name="price" value="<%= b.getPrice() %>">
                          <input type="hidden" name="quantity" value="1">
                          <input type="hidden" name="author" value="<%= b.getAuthor() %>">
                          <input type="hidden" name="image" value="<%= b.getImage() %>">
                          <input type="hidden" name="ajax" value="true">

                          <div class="d-grid gap-2">
                              <button type="submit" class="btn btn-warning text-white btn-sm"><i class="fas fa-cart-plus"></i> Thêm vào giỏ</button>
                              <a href="javascript:void(0)" 
                                 onclick="handleBuyNow(<%= stock %>, '${pageContext.request.contextPath}/cart/buyNow.jsp?id=<%= b.getId() %>&title=<%= b.getTitle() %>&price=<%= b.getPrice() %>&quantity=1')" 
                                 class="btn btn-outline-secondary btn-sm">Mua ngay</a>
                          </div>
                        </form>
                    <% } else { %>
                        <div class="d-grid">
                            <button class="btn btn-secondary btn-sm disabled"><i class="fas fa-ban"></i> Hết hàng</button>
                        </div>
                    <% } %>
                </div>
              </div>
            </div>
          </div>
        <% } } else { %>
          <div class="col-12 text-center py-5">
              <h5 class="text-muted">Không tìm thấy sách nào.</h5>
          </div>
        <% } %>
      </div>
    </div>
  </div>
</div>

<footer class="bg-dark text-white py-4 mt-auto">
  <div class="container text-center">
      <h5 class="fw-bold text-warning mb-3">📚 BetaBook Store</h5>
      <p class="small text-muted mb-0">© 2025 BetaBook. All rights reserved.</p>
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