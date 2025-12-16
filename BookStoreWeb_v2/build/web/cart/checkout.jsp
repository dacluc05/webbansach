<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.User" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Thanh toán - BetaBook</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background-color: #f0f2f5;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .checkout-card {
            max-width: 800px;
            margin: 50px auto;
            border-radius: 16px;
            border: none;
            box-shadow: 0 10px 30px rgba(0,0,0,0.08);
            background: #fff;
            overflow: hidden;
        }
        .checkout-header {
            background-color: #0d6efd; /* Màu xanh chủ đạo */
            color: white;
            padding: 20px;
            text-align: center;
        }
        .checkout-body {
            padding: 40px;
        }
        .qr-section {
            background-color: #f8f9fa;
            border-radius: 12px;
            padding: 20px;
            text-align: center;
            border: 1px dashed #ced4da;
        }
        .qr-img {
            width: 200px;
            height: 200px;
            object-fit: contain;
            border-radius: 8px;
            border: 1px solid #ddd;
            margin-bottom: 10px;
            background: white;
        }
        .order-summary {
            background-color: #fff3cd;
            border-radius: 10px;
            padding: 15px;
            margin-bottom: 20px;
            border: 1px solid #ffecb5;
        }
        .total-price {
            color: #dc3545;
            font-weight: 800;
            font-size: 1.4rem;
        }
        .btn-confirm {
            width: 100%;
            padding: 12px;
            border-radius: 8px;
            font-weight: 600;
            font-size: 1.1rem;
        }
    </style>
</head>
<body>

<%
    // 1. Kiểm tra đăng nhập
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/account/login.jsp?msg=login_required");
        return;
    }

    // 2. Lấy thông tin sản phẩm từ Session (Chức năng Mua ngay)
    Integer id = (Integer) session.getAttribute("buyNowId");
    String title = (String) session.getAttribute("buyNowTitle");
    Double price = (Double) session.getAttribute("buyNowPrice");
    Integer quantity = (Integer) session.getAttribute("buyNowQuantity");

    // Nếu không có dữ liệu mua hàng thì quay về trang chủ
    if (id == null || title == null || price == null || quantity == null) {
%>
    <div class="container py-5 text-center">
        <div class="alert alert-warning">
            <h4>Giỏ hàng trống hoặc chưa chọn sản phẩm!</h4>
        </div>
        <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-primary mt-3">← Về trang chủ</a>
    </div>
<%
        return;
    }
    
    // Tính tổng tiền
    double total = price * quantity;
%>

<div class="container">
    <div class="checkout-card">
        <div class="checkout-header">
            <h3 class="m-0"> Xác nhận thanh toán</h3>
        </div>
        
        <div class="checkout-body">
            <div class="row">
                <div class="col-md-7 border-end">
                    <h5 class="mb-3"> Thông tin nhận hàng</h5>
                    
                    <form action="${pageContext.request.contextPath}/cart-buy" method="post">
                        <input type="hidden" name="action" value="buyNow">
                        
                        <div class="mb-3">
                            <label class="form-label">Họ và tên</label>
                            <input type="text" class="form-control" name="fullname" value="<%= user.getFullname() != null ? user.getFullname() : "" %>" required>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label">Số điện thoại</label>
                            <input type="tel" class="form-control" name="phone" placeholder="Nhập số điện thoại liên hệ..." required>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label">Địa chỉ giao hàng</label>
                            <textarea class="form-control" name="address" rows="2" placeholder="Số nhà, đường, phường/xã..." required></textarea>
                        </div>

                        <div class="order-summary">
                            <strong>Sản phẩm:</strong> <%= title %><br>
                            <strong>Số lượng:</strong> <%= quantity %> cuốn<br>
                            <hr class="my-2">
                            <div class="d-flex justify-content-between align-items-center">
                                <span>Tổng thanh toán:</span>
                                <span class="total-price"><%= String.format("%,.0f", total) %> đ</span>
                            </div>
                        </div>

                        <button type="submit" class="btn btn-success btn-confirm"> Đã chuyển khoản & Đặt hàng</button>
                        <div class="text-center mt-3">
                            <a href="${pageContext.request.contextPath}/index.jsp" class="text-decoration-none text-muted">← Hủy và quay lại</a>
                        </div>
                    </form>
                </div>

                <div class="col-md-5 d-flex flex-column justify-content-center">
                    <div class="qr-section">
                        <h6 class="text-primary fw-bold mb-3">Quét mã để thanh toán</h6>
                        
                        <img src="${pageContext.request.contextPath}/images/qrcode.jpg" 
                             alt="QR Code Payment" 
                             class="qr-img">
                        
                        <p class="small text-muted mt-2">
                            
                            Nội dung chuyển khoản: <strong>Tên + SĐT</strong>
                        </p>
                        <div class="alert alert-info py-2" style="font-size: 0.9rem;">
                            <i class="bi bi-info-circle"></i> Vui lòng chuyển khoản đúng số tiền <strong><%= String.format("%,.0f", total) %> đ</strong> trước khi bấm đặt hàng.
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<footer class="text-center mt-4 mb-5 text-muted small">
    &copy; 2025 BetaBook Project. All rights reserved.
</footer>

</body>
</html>