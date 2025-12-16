<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, model.Book, model.User, dao.BookDAO" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Giỏ hàng của bạn - BetaBook</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <style>
        body { background-color: #f8f9fa; }
        .cart-item-img {
            width: 70px; 
            height: 90px; 
            object-fit: contain;
            border: 1px solid #eee;
            border-radius: 4px;
            padding: 2px;
            background: #fff;
        }
        .col-img { width: 10%; }
        .col-name { width: 30%; text-align: center; }
        .col-auth { width: 15%; }
        .col-price { width: 12%; }
        .col-qty { width: 10%; }
        .col-total { width: 13%; }
        .col-action { width: 10%; }
        
        .qty-input {
            width: 60px;
            text-align: center;
            border: 1px solid #ced4da;
            border-radius: 4px;
            padding: 5px;
        }
        
        .qty-btn {
            width: 30px;
            height: 30px;
            padding: 0;
            font-size: 14px;
            line-height: 1;
        }
        
        .qty-controls {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 5px;
        }
        
        .stock-info {
            font-size: 0.75rem;
            color: #6c757d;
            margin-top: 2px;
        }
    </style>
</head>
<body>

<nav class="navbar navbar-light bg-white shadow-sm mb-4">
    <div class="container">
        <a class="navbar-brand fw-bold text-warning" href="${pageContext.request.contextPath}/index.jsp">📚 BetaBook</a>
        <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-outline-secondary btn-sm">
            <i class="fas fa-arrow-left"></i> Tiếp tục mua hàng
        </a>
    </div>
</nav>

<%
    User user = (User) session.getAttribute("user");
    List<Book> cart = (List<Book>) session.getAttribute("cart");
%>

<div class="container my-5">
    <h2 class="text-center text-warning fw-bold mb-4"><i class="fas fa-shopping-cart"></i> Giỏ hàng của bạn</h2>

    <%
        if (cart == null || cart.isEmpty()) {
    %>
        <div class="text-center py-5 bg-white rounded shadow-sm">
            <i class="fas fa-shopping-basket fa-4x text-muted mb-3"></i>
            <h4 class="text-muted mb-3">Giỏ hàng của bạn đang trống</h4>
            <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-warning text-white mt-3 px-4">
                Khám phá sách ngay
            </a>
        </div>
    <%
        } else {
            double total = 0;
    %>
        <div class="card shadow-sm border-0 rounded-3 overflow-hidden">
            <div class="card-body p-0">
                <table class="table table-hover align-middle mb-0 text-center">
                    <thead class="bg-warning text-white">
                        <tr>
                            <th class="col-img py-3">Ảnh</th>
                            <th class="col-name py-3">Tên sách</th>
                            <th class="col-auth py-3">Tác giả</th>
                            <th class="col-price py-3">Giá</th>
                            <th class="col-qty py-3">Số lượng</th>
                            <th class="col-total py-3">Thành tiền</th>
                            <th class="col-action py-3">Hành động</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            for (int i = 0; i < cart.size(); i++) {
                                Book b = cart.get(i);
                                double subtotal = b.getPrice() * b.getQuantity();
                                total += subtotal;
                                
                                // Lấy thông tin tồn kho thực tế từ database
                                BookDAO daoCart = new BookDAO();
                                Book bookDB = daoCart.getBookById(b.getId());
                                int stock = (bookDB != null && bookDB.getQuantity() > 0) ? bookDB.getQuantity() : 0;
                        %>
                            <tr>
                                <td>
                                    <img src="${pageContext.request.contextPath}/images/<%= b.getImage() %>" 
                                         class="cart-item-img"
                                         onerror="this.src='https://via.placeholder.com/70x90?text=No+Img'">
                                </td>
                                <td class="fw-bold text-dark">
                                    <%= b.getTitle() %>
                                </td>
                                <td class="text-muted small"><%= (b.getAuthor() != null) ? b.getAuthor() : "N/A" %></td>
                                <td><%= String.format("%,.0f", b.getPrice()) %> đ</td>
                                <td>
                                    <div class="qty-controls">
                                        <button class="btn btn-sm btn-outline-secondary qty-btn" 
                                                onclick="updateQuantity(<%= i %>, -1)">
                                            <i class="fas fa-minus"></i>
                                        </button>
                                        <input type="number" value="<%= b.getQuantity() %>" 
                                               min="1" max="<%= stock %>"
                                               class="qty-input" id="qty-<%= i %>" 
                                               onchange="updateQuantityInput(<%= i %>, this.value)">
                                        <button class="btn btn-sm btn-outline-secondary qty-btn" 
                                                onclick="updateQuantity(<%= i %>, 1)">
                                            <i class="fas fa-plus"></i>
                                        </button>
                                    </div>
                                    <div class="stock-info">Còn <%= stock %> cuốn</div>
                                </td>
                                <td class="fw-bold text-danger" id="subtotal-<%= i %>">
                                    <%= String.format("%,.0f", subtotal) %> đ
                                </td>
                                <td>
                                    <a href="removeFromCart.jsp?id=<%= b.getId() %>" 
                                       class="btn btn-danger btn-sm" title="Xóa">
                                        <i class="fas fa-trash"></i>
                                    </a>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>

        <div class="row mt-4 justify-content-center">
            <div class="col-md-6 col-lg-5">
                <div class="bg-white p-4 rounded shadow-sm border">
                    <div class="d-flex justify-content-between align-items-center mb-2">
                        <span class="text-muted">Tổng số lượng:</span>
                        <strong class="text-dark"><%= cart.size() %> sản phẩm</strong>
                    </div>
                    <hr class="my-2">
                    <div class="d-flex justify-content-between align-items-center mb-4">
                        <h5 class="mb-0 fw-bold text-dark">Tổng thanh toán:</h5>
                        <h4 class="fw-bold text-danger mb-0" id="total-price">
                            <%= String.format("%,.0f", total) %> VND
                        </h4>
                    </div>
                    
                    <% if (user == null) { %>
                        <div class="alert alert-warning text-center py-2 small mb-0">
                            <i class="fas fa-lock"></i> Vui lòng 
                            <a href="${pageContext.request.contextPath}/account/login.jsp" 
                               class="fw-bold text-dark text-decoration-underline">Đăng nhập</a> 
                            để thanh toán.
                        </div>
                    <% } else { %>
                        <button class="btn btn-success w-100 py-2 fw-bold shadow-sm" 
                                data-bs-toggle="modal" data-bs-target="#qrModal">
                            <i class="fas fa-money-check-alt me-2"></i> Tiến hành Thanh toán
                        </button>
                    <% } %>
                </div>
            </div>
        </div>

        <!-- Modal Thanh toán -->
        <div class="modal fade" id="qrModal" tabindex="-1" aria-hidden="true">
          <div class="modal-dialog modal-dialog-centered modal-lg">
            <div class="modal-content">
              <div class="modal-header bg-primary text-white">
                <h5 class="modal-title fw-bold"> Xác nhận thanh toán</h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
              </div>
              <div class="modal-body p-4">
                <div class="row">
                  <div class="col-md-7 border-end pe-4">
                    <h6 class="mb-3 fw-bold"> Thông tin nhận hàng</h6>
                    
                    <form action="${pageContext.request.contextPath}/cart-buy" method="post">
                        <input type="hidden" name="action" value="checkoutCart">
                        
                        <div class="mb-3">
                            <label class="form-label">Họ và tên</label>
                            <input type="text" class="form-control" name="fullname" 
                                   value="<%= (user!=null && user.getFullname()!=null) ? user.getFullname() : "" %>" 
                                   required>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label">Số điện thoại</label>
                            <input type="tel" class="form-control" name="phone" 
                                   placeholder="Nhập số điện thoại liên hệ..." required>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label">Địa chỉ giao hàng</label>
                            <textarea class="form-control" name="address" rows="2" 
                                      placeholder="Số nhà, đường, phường/xã..." required></textarea>
                        </div>

                        <div class="bg-warning bg-opacity-10 border border-warning rounded p-3 mb-3">
                            <strong>Tổng số sản phẩm:</strong> <%= cart.size() %> sản phẩm<br>
                            <hr class="my-2">
                            <div class="d-flex justify-content-between align-items-center">
                                <span class="fw-bold">Tổng thanh toán:</span>
                                <span class="text-danger fw-bold fs-5" id="modal-total">
                                    <%= String.format("%,.0f", total) %> đ
                                </span>
                            </div>
                        </div>

                        <button type="submit" class="btn btn-success w-100 py-2 fw-bold">
                             Đã chuyển khoản & Đặt hàng
                        </button>
                        <div class="text-center mt-2">
                            <button type="button" class="btn btn-link text-muted text-decoration-none" 
                                    data-bs-dismiss="modal">
                                ← Hủy và quay lại
                            </button>
                        </div>
                    </form>
                  </div>

                  <div class="col-md-5 d-flex flex-column justify-content-center">
                    <div class="text-center bg-light rounded p-3 border border-dashed">
                        <h6 class="text-primary fw-bold mb-3"> Quét mã để thanh toán</h6>
                        
                        <img src="${pageContext.request.contextPath}/images/qrcode.jpg" 
                             alt="QR Thanh toán" 
                             class="img-fluid rounded shadow mb-3" 
                             style="max-width: 200px; border: 1px solid #ddd; background: white;">
                        
                        <p class="small text-muted mb-2">
                            Nội dung chuyển khoản: <strong>Tên + SĐT</strong>
                        </p>
                        <div class="alert alert-info py-2 mb-0" style="font-size: 0.85rem;">
                            <i class="fas fa-info-circle"></i> Vui lòng chuyển khoản đúng số tiền 
                            <strong id="modal-total-qr"><%= String.format("%,.0f", total) %> đ</strong> 
                            trước khi bấm đặt hàng.
                        </div>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>

    <%
        }
    %>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>
// Lưu thông tin giỏ hàng với số lượng tồn kho
const cartData = [
    <% 
    if (cart != null) {
        BookDAO daoJS = new BookDAO();
        for (int i = 0; i < cart.size(); i++) {
            Book b = cart.get(i);
            Book bookDB = daoJS.getBookById(b.getId());
            int stock = (bookDB != null && bookDB.getQuantity() > 0) ? bookDB.getQuantity() : 0;
    %>
    {
        id: <%= b.getId() %>,
        price: <%= b.getPrice() %>,
        quantity: <%= b.getQuantity() %>,
        stock: <%= stock %>,
        title: "<%= b.getTitle() %>"
    }<%= (i < cart.size() - 1) ? "," : "" %>
    <% 
        } 
    }
    %>
];

// Hàm cập nhật số lượng khi nhấn nút +/-
function updateQuantity(index, change) {
    const qtyInput = document.getElementById('qty-' + index);
    const item = cartData[index];
    let currentQty = parseInt(qtyInput.value);
    let newQty = currentQty + change;
    
    // Giới hạn tối thiểu
    if (newQty < 1) {
        newQty = 1;
    }
    
    // Kiểm tra số lượng tồn kho
    if (newQty > item.stock) {
        alert('⚠️ SỐ LƯỢNG KHÔNG ĐỦ\n\n' +
              'Xin lỗi! Sách "' + item.title + '" hiện chỉ còn ' + item.stock + ' cuốn trong kho.\n\n' +
              'Vui lòng giảm số lượng hoặc liên hệ BetaBook để được tư vấn.');
        return;
    }
    
    qtyInput.value = newQty;
    item.quantity = newQty;
    
    // Cập nhật UI và gửi request
    updateCartUI(index);
    sendUpdateToServer(item.id, newQty);
}

// Hàm cập nhật khi người dùng nhập trực tiếp
function updateQuantityInput(index, value) {
    const item = cartData[index];
    let newQty = parseInt(value);
    
    // Validate
    if (isNaN(newQty) || newQty < 1) {
        newQty = 1;
    }
    
    // Kiểm tra số lượng tồn kho
    if (newQty > item.stock) {
        alert('⚠️ SỐ LƯỢNG KHÔNG ĐỦ\n\n' +
              'Xin lỗi! Sách "' + item.title + '" hiện chỉ còn ' + item.stock + ' cuốn trong kho.\n\n' +
              'Vui lòng giảm số lượng hoặc liên hệ BetaBook để được tư vấn.');
        newQty = item.stock;
    }
    
    document.getElementById('qty-' + index).value = newQty;
    item.quantity = newQty;
    
    // Cập nhật UI và gửi request
    updateCartUI(index);
    sendUpdateToServer(item.id, newQty);
}

// Cập nhật giao diện (thành tiền và tổng tiền)
function updateCartUI(index) {
    const item = cartData[index];
    const subtotal = item.price * item.quantity;
    
    // Cập nhật thành tiền của sản phẩm
    document.getElementById('subtotal-' + index).textContent = 
        subtotal.toLocaleString('vi-VN') + ' đ';
    
    // Tính tổng tiền toàn bộ giỏ hàng
    let total = 0;
    cartData.forEach(item => {
        total += item.price * item.quantity;
    });
    
    // Cập nhật tổng tiền
    document.getElementById('total-price').textContent = 
        total.toLocaleString('vi-VN') + ' VND';
    
    // Cập nhật trong modal
    const modalTotal = document.getElementById('modal-total');
    if (modalTotal) {
        modalTotal.textContent = total.toLocaleString('vi-VN') + ' đ';
    }
    
    const modalTotalQR = document.getElementById('modal-total-qr');
    if (modalTotalQR) {
        modalTotalQR.textContent = total.toLocaleString('vi-VN') + ' đ';
    }
}

// Gửi request cập nhật số lượng lên server
function sendUpdateToServer(bookId, quantity) {
    const url = '${pageContext.request.contextPath}/cart/updateCart.jsp?id=' + bookId + '&quantity=' + quantity;
    
    fetch(url)
        .then(response => {
            if (!response.ok) {
                console.error('Lỗi cập nhật giỏ hàng');
            }
        })
        .catch(error => {
            console.error('Lỗi kết nối:', error);
        });
}
</script>
</body>
</html>