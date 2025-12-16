<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, model.User, model.Book, dao.BookDAO" %>
<% request.setCharacterEncoding("UTF-8"); %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản trị - BetaBook</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body class="bg-light">
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"admin".equalsIgnoreCase(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/account/login.jsp");
        return;
    }
%>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm">
  <div class="container">
    <a class="navbar-brand fw-bold text-warning" href="#">📚 BetaBook Admin</a>
    <div class="d-flex align-items-center">
        <span class="text-light me-3">Xin chào, <b><%= user.getFullname() %></b></span>
        <a href="<%= request.getContextPath() %>/account/logout.jsp" class="btn btn-outline-light btn-sm">Đăng xuất</a>
    </div>
  </div>
</nav>
<div class="container my-4">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h3 class="fw-bold text-primary">📦 Quản lý Kho Sách</h3>
        <a href="addBook.jsp" class="btn btn-success"><i class="bi bi-plus-lg"></i> Thêm sách mới</a>
    </div>
    <div class="card shadow-sm">
        <div class="table-responsive">
            <table class="table table-hover align-middle mb-0 text-center">
                <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>Ảnh</th>
                        <th>Tên sách</th>
                        <th>Tác giả</th>
                        <th>Giá</th>
                        <th>Số lượng kho</th>
                        <th>Hành động</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        BookDAO dao = new BookDAO();
                        List<Book> list = dao.getAllBooks();
                        if (list != null && !list.isEmpty()) {
                            for (Book b : list) {
                    %>
                    <tr>
                        <td><%= b.getId() %></td>
                        <td>
                            <img src="${pageContext.request.contextPath}/images/<%= b.getImage() %>" 
                                 width="50" height="70" class="rounded border" 
                                 onerror="this.src='https://via.placeholder.com/50x70?text=NoImg'">
                        </td>
                        <td class="fw-bold"><%= b.getTitle() %></td>
                        <td class="text-muted"><%= b.getAuthor() %></td>
                        <td class="text-danger fw-bold"><%= String.format("%,.0f", b.getPrice()) %> ₫</td>
                        
                        <td>
                            <% 
                            int stock = b.getQuantity();
                            if (stock == 0) { 
                            %>
                                <span class="badge bg-dark">Hết hàng (0)</span>
                            <% } else if (stock < 10) { %>
                                <span class="badge bg-danger">Sắp hết (<%= stock %>)</span>
                            <% } else if (stock < 30) { %>
                                <span class="badge bg-warning text-dark"><%= stock %> cuốn</span>
                            <% } else { %>
                                <span class="badge bg-success"><%= stock %> cuốn</span>
                            <% } %>
                        </td>
                        
                        <td>
                            <a href="editBook.jsp?id=<%= b.getId() %>" 
                               class="btn btn-sm btn-warning me-1" title="Sửa">
                                <i class="bi bi-pencil-square"></i>
                            </a>
                            <a href="deleteBook.jsp?id=<%= b.getId() %>" 
                               onclick="return confirm('Bạn có chắc muốn xóa sách này?')" 
                               class="btn btn-sm btn-danger" title="Xóa">
                                <i class="bi bi-trash3"></i>
                            </a>
                        </td>
                    </tr>
                    <% 
                            }
                        } else {
                    %>
                    <tr>
                        <td colspan="7" class="text-center text-muted py-4">
                            Chưa có sách nào trong kho
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>
</div>
</body>
</html>