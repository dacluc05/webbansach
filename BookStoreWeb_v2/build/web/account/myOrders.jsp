<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, model.User, model.Order, dao.OrderDAO" %>
<%@ page import="java.text.SimpleDateFormat" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đơn hàng của tôi - BetaBook</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>
<body class="bg-light">

<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<nav class="navbar navbar-dark bg-warning shadow-sm mb-4">
    <div class="container">
        <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/index.jsp">📚 BetaBook</a>
        <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-outline-light btn-sm">
            <i class="fas fa-arrow-left"></i> Về trang chủ
        </a>
    </div>
</nav>

<div class="container">
    <h3 class="mb-4 fw-bold text-primary"><i class="fas fa-receipt"></i> Đơn hàng của bạn</h3>
    
    <div class="card shadow-sm border-0">
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-hover align-middle text-center mb-0">
                    <thead class="table-primary">
                        <tr>
                            <th>Mã đơn</th>
                            <th>Ngày đặt</th>
                            <th>Người nhận</th>
                            <th>Tổng tiền</th>
                            <th>Trạng thái</th>
                            <th>Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            OrderDAO dao = new OrderDAO();
                            List<Order> list = dao.getOrdersByUserId(user.getId());
                            
                            // 👇 SỬA Ở ĐÂY: Định dạng giờ Việt Nam
                            SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy HH:mm:ss");
                            sdf.setTimeZone(TimeZone.getTimeZone("Asia/Ho_Chi_Minh")); // Ép về múi giờ VN
                            
                            if (list != null && !list.isEmpty()) {
                                for (Order o : list) {
                        %>
                        <tr>
                            <td class="fw-bold">#<%= o.getId() %></td>
                            
                            <td><%= sdf.format(o.getOrderDate()) %></td>
                            
                            <td class="text-start">
                                <strong><%= o.getFullname() %></strong><br>
                                <small class="text-muted"><%= o.getPhone() %></small><br>
                                <small class="text-muted"><%= o.getAddress() %></small>
                            </td>
                            <td class="text-danger fw-bold"><%= String.format("%,.0f", o.getTotalMoney()) %> đ</td>
                            <td>
                                <% if(o.getStatus().equals("Đang xử lý")) { %>
                                    <span class="badge bg-warning text-dark">Đang xử lý</span>
                                <% } else if(o.getStatus().equals("Hoàn thành")) { %>
                                    <span class="badge bg-success">Hoàn thành</span>
                                <% } else if(o.getStatus().equals("Đã hủy")) { %>
                                    <span class="badge bg-danger">Đã hủy</span>
                                <% } else { %>
                                    <span class="badge bg-secondary"><%= o.getStatus() %></span>
                                <% } %>
                            </td>
                            <td>
                                <a href="orderDetail.jsp?id=<%= o.getId() %>" class="btn btn-sm btn-outline-primary me-1" title="Xem chi tiết">
                                    <i class="fas fa-eye"></i>
                                </a>

                                <% if("Đang xử lý".equals(o.getStatus())) { %>
                                    <a href="${pageContext.request.contextPath}/cart-buy?action=cancel&id=<%= o.getId() %>" 
                                       class="btn btn-sm btn-outline-danger" 
                                       onclick="return confirm('Bạn có chắc chắn muốn hủy đơn hàng này không?');"
                                       title="Hủy đơn hàng">
                                        <i class="fas fa-times"></i>
                                    </a>
                                <% } %>
                            </td>
                        </tr>
                        <%      }
                            } else {
                        %>
                        <tr>
                            <td colspan="6" class="py-5 text-muted">
                                <i class="fas fa-box-open fa-3x mb-3"></i><br>
                                Bạn chưa có đơn hàng nào.
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

</body>
</html>