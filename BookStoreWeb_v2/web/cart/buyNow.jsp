<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.User, model.Book, dao.BookDAO" %>

<%
    // 1. Kiểm tra đăng nhập
    User user = (User) session.getAttribute("user");
    if (user == null) {
        session.setAttribute("redirectAfterLogin", request.getRequestURI() + "?" + request.getQueryString());
        response.sendRedirect("../account/login.jsp?msg=login_required");
        return;
    }

    // 2. Lấy ID sách
    String idStr = request.getParameter("id");
    if (idStr == null) {
        response.sendRedirect(request.getContextPath() + "/index.jsp");
        return;
    }

    int id = Integer.parseInt(idStr);
    int quantity = 1;
    try {
        quantity = Integer.parseInt(request.getParameter("quantity"));
    } catch(Exception e) {}

    // 3. 🔥 SỬA LỖI: Lấy thông tin sách từ Database (Thay vì lấy từ URL)
    // Cách này giúp lấy được tên ảnh chính xác và giá tiền chuẩn
    BookDAO dao = new BookDAO();
    Book book = dao.getBookById(id);

    if (book == null) {
        out.print("<script>alert('Sách không tồn tại!'); window.location='../index.jsp';</script>");
        return;
    }

    // Kiểm tra tồn kho
    if (quantity > book.getStock()) {
        out.print("<script>alert('Tiếc quá! Sản phẩm này vừa hết hàng.'); window.location='../index.jsp';</script>");
        return;
    }

    // Lấy dữ liệu chuẩn từ DB
    String title = book.getTitle();
    double price = book.getPrice();
    String image = book.getImage(); // ✅ Lấy ảnh từ DB, đảm bảo không bị null

    // 4. Tạo đối tượng Book cho Session (để Controller xử lý)
    Book buyNowItem = new Book();
    buyNowItem.setId(id);
    buyNowItem.setTitle(title);
    buyNowItem.setPrice(price);
    buyNowItem.setQuantity(quantity); 
    buyNowItem.setImage(image);
    
    session.setAttribute("buyNowItem", buyNowItem);
    
    double total = price * quantity;
%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mua ngay - BetaBook</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fa; }
    </style>
</head>
<body class="bg-light">

<div class="container mt-5 mb-5">
    <div class="row justify-content-center">
        <div class="col-md-9 col-lg-8">
            <div class="card shadow-sm border-0">
                <div class="card-header bg-success text-white fw-bold py-3">
                    <i class="fas fa-rocket"></i> Mua ngay: Xác nhận đơn hàng
                </div>
                <div class="card-body p-4">
                    
                    <div class="d-flex align-items-center mb-4 p-3 bg-white border rounded">
                        <img src="${pageContext.request.contextPath}/images/<%= image %>" 
                             width="70" height="100" style="object-fit: contain;" 
                             class="rounded border me-3"
                             onerror="this.src='https://via.placeholder.com/70x100?text=No+Img'">
                        
                        <div class="flex-grow-1">
                            <h5 class="mb-1 fw-bold text-dark"><%= title %></h5>
                            <p class="mb-0 text-muted small">Đơn giá: <%= String.format("%,.0f", price) %> đ</p>
                            <p class="mb-0 text-muted small">Số lượng: <strong><%= quantity %></strong></p>
                        </div>
                        <div class="text-end">
                            <small class="text-muted">Thành tiền:</small>
                            <h4 class="text-danger fw-bold mb-0"><%= String.format("%,.0f", total) %> đ</h4>
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-md-7 border-end pe-4">
                            <h6 class="fw-bold mb-3 text-primary"> Thông tin giao hàng</h6>
                            <form action="${pageContext.request.contextPath}/cart-buy" method="post">
                                <input type="hidden" name="action" value="buyNow">
                                
                                <div class="mb-3">
                                    <label class="form-label fw-semibold">Họ và tên</label>
                                    <input type="text" name="fullname" class="form-control" value="<%= user.getFullname() %>" required>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label fw-semibold">Số điện thoại</label>
                                    <input type="tel" name="phone" class="form-control" placeholder="Nhập số điện thoại..." required>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label fw-semibold">Địa chỉ nhận hàng</label>
                                    <textarea name="address" class="form-control" rows="3" placeholder="Số nhà, tên đường, phường/xã..." required></textarea>
                                </div>
                                
                                <button type="submit" class="btn btn-success w-100 py-2 fw-bold shadow-sm">
                                     Đã chuyển khoản & Đặt hàng
                                </button>
                                <div class="text-center mt-3">
                                    <a href="../index.jsp" class="text-decoration-none text-secondary">← Hủy bỏ</a>
                                </div>
                            </form>
                        </div>

                        <div class="col-md-5 text-center d-flex flex-column justify-content-center pt-3 pt-md-0">
                             <div class="p-3 bg-light border rounded">
                                 <h6 class="fw-bold mb-3 text-dark">Thanh toán chuyển khoản</h6>
                                 <img src="${pageContext.request.contextPath}/images/qrcode.jpg" class="img-fluid mb-3 rounded border" style="max-width: 180px;">
                                 
                                 
                                 <p class="small text-muted mb-1">Nội dung: <strong>[Tên] + [SĐT]</strong></p>
                                 <div class="alert alert-warning py-1 px-2 mt-2 mb-0" style="font-size: 0.85rem;">
                                    Vui lòng chuyển khoản trước khi ấn xác nhận.
                                 </div>
                             </div>
                        </div>
                    </div>

                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://kit.fontawesome.com/a2d04b1d2f.js" crossorigin="anonymous"></script>

</body>
</html>