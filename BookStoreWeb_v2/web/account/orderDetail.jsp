<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, model.User, model.OrderDetail, dao.OrderDAO" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chi tiết đơn hàng - BetaBook</title>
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

    String idStr = request.getParameter("id");
    if (idStr == null) {
        response.sendRedirect("myOrders.jsp");
        return;
    }

    int orderId = Integer.parseInt(idStr);
    OrderDAO dao = new OrderDAO();
    List<OrderDetail> details = dao.getOrderDetailsById(orderId);
%>

<nav class="navbar navbar-dark bg-warning shadow-sm mb-4">
    <div class="container">
        <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/index.jsp">📚 BetaBook</a>
        <a href="myOrders.jsp" class="btn btn-outline-light btn-sm">
            <i class="fas fa-arrow-left"></i> Quay lại danh sách đơn
        </a>
    </div>
</nav>

<div class="container">
    <div class="card shadow-sm border-0">
        <div class="card-header bg-white py-3">
            <h5 class="mb-0 text-primary fw-bold">
                <i class="fas fa-file-invoice-dollar"></i> Chi tiết đơn hàng #<%= orderId %>
            </h5>
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-hover align-middle text-center mb-0">
                    <thead class="table-light">
                        <tr>
                            <th>Ảnh</th>
                            <th class="text-start">Tên sách</th>
                            <th>Giá mua</th>
                            <th>Số lượng</th>
                            <th>Thành tiền</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            double grandTotal = 0;
                            if (details != null && !details.isEmpty()) {
                                for (OrderDetail d : details) {
                                    double total = d.getPrice() * d.getQuantity();
                                    grandTotal += total;
                        %>
                        <tr>
                            <td>
                                <img src="${pageContext.request.contextPath}/images/<%= d.getBookImage() %>" 
                                     width="50" height="70" 
                                     style="object-fit: contain;"
                                     class="border rounded">
                            </td>
                            <td class="text-start fw-bold text-dark"><%= d.getBookTitle() %></td>
                            <td><%= String.format("%,.0f", d.getPrice()) %> đ</td>
                            <td>x<%= d.getQuantity() %></td>
                            <td class="text-danger fw-bold"><%= String.format("%,.0f", total) %> đ</td>
                        </tr>
                        <%      }
                            } else {
                        %>
                        <tr>
                            <td colspan="5" class="py-4">Không tìm thấy chi tiết đơn hàng.</td>
                        </tr>
                        <% } %>
                    </tbody>
                    <tfoot class="table-light">
                        <tr>
                            <td colspan="4" class="text-end fw-bold py-3">Tổng cộng:</td>
                            <td class="text-danger fw-bold fs-5 py-3"><%= String.format("%,.0f", grandTotal) %> đ</td>
                        </tr>
                    </tfoot>
                </table>
            </div>
        </div>
    </div>
</div>

</body>
</html>