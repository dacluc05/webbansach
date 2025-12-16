<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.BookDAO, model.Book" %>
<%
    request.setCharacterEncoding("UTF-8");
    response.setContentType("text/html; charset=UTF-8");
%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chỉnh sửa sách - BetaBook Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
</head>

<body class="bg-light">

<%
    BookDAO dao = new BookDAO();
    String idStr = request.getParameter("id");
    Book b = null;
    String message = "";
    String alertType = "";
    
    // 1. Load thông tin sách cũ
    if (idStr != null) {
        try {
            b = dao.getBookById(Integer.parseInt(idStr));
        } catch (Exception e) {
            message = "Không tìm thấy sách!";
            alertType = "danger";
        }
    }

    // 2. Xử lý khi bấm nút Lưu thay đổi
    if (request.getParameter("title") != null && b != null) {
        try {
            b.setTitle(request.getParameter("title"));
            b.setAuthor(request.getParameter("author"));
            b.setPrice(Double.parseDouble(request.getParameter("price")));
            b.setImage(request.getParameter("image"));
            b.setCategoryId(Integer.parseInt(request.getParameter("category_id")));
            
            // Cập nhật số lượng tồn kho
            int qtyInput = Integer.parseInt(request.getParameter("quantity"));
            b.setQuantity(qtyInput);

            // Lấy mô tả
            String desc = request.getParameter("description");
            if (desc == null) desc = "";
            b.setDescription(desc);

            boolean ok = dao.updateBook(b);
            if (ok) {
                response.sendRedirect("dashboard.jsp");
                return;
            } else {
                message = "Cập nhật thất bại!";
                alertType = "danger";
            }
        } catch (Exception e) {
            message = "Lỗi: " + e.getMessage();
            alertType = "danger";
        }
    }
%>

<nav class="navbar navbar-dark bg-dark shadow-sm mb-4">
  <div class="container">
    <a class="navbar-brand fw-bold text-warning" href="dashboard.jsp">
        <i class="bi bi-arrow-left-circle"></i> Quay lại Dashboard
    </a>
  </div>
</nav>

<div class="container" style="max-width: 900px;">
    <h3 class="text-center text-primary fw-bold mb-4">
        <i class="bi bi-pencil-square"></i> Chỉnh sửa thông tin sách
    </h3>
    
    <% if (!message.isEmpty()) { %>
        <div class="alert alert-<%= alertType %> alert-dismissible fade show">
            <%= message %>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    <% } %>
    
    <% if (b != null) { %>
    <form method="post" class="card p-4 shadow-sm">
        <input type="hidden" name="id" value="<%= b.getId() %>">
        
        <div class="row">
            <!-- Cột trái -->
            <div class="col-md-6">
                <div class="mb-3">
                    <label class="form-label fw-bold">
                        <i class="bi bi-book"></i> Tên sách <span class="text-danger">*</span>
                    </label>
                    <input type="text" name="title" value="<%= b.getTitle() %>" 
                           class="form-control" required>
                </div>
                
                <div class="mb-3">
                    <label class="form-label fw-bold">
                        <i class="bi bi-person"></i> Tác giả <span class="text-danger">*</span>
                    </label>
                    <input type="text" name="author" value="<%= b.getAuthor() %>" 
                           class="form-control" required>
                </div>
                
                <div class="mb-3">
                    <label class="form-label fw-bold">
                        <i class="bi bi-tag"></i> Giá bán (VNĐ) <span class="text-danger">*</span>
                    </label>
                    <input type="number" step="1000" name="price" 
                           value="<%= String.format("%.0f", b.getPrice()) %>" 
                           class="form-control" required>
                </div>
                
                <div class="mb-3">
                    <label class="form-label fw-bold">
                        <i class="bi bi-image"></i> Ảnh bìa (Tên file)
                    </label>
                    <input type="text" name="image" value="<%= b.getImage() %>" 
                           class="form-control">
                </div>
            </div>
            
            <!-- Cột phải -->
            <div class="col-md-6">
                <div class="mb-3">
                    <label class="form-label fw-bold">
                        <i class="bi bi-folder"></i> Danh mục (ID) <span class="text-danger">*</span>
                    </label>
                    <input type="number" name="category_id" value="<%= b.getCategoryId() %>" 
                           class="form-control" required>
                </div>
                
                <div class="mb-3">
                    <label class="form-label fw-bold text-danger">
                        <i class="bi bi-box-seam"></i> Số lượng trong kho <span class="text-danger">*</span>
                    </label>
                    <input type="number" name="quantity" value="<%= b.getQuantity() %>" 
                           class="form-control border-danger" min="0" required>
                    <small class="text-danger fw-semibold">
                        Số lượng hiện có: <strong><%= b.getQuantity() %> cuốn</strong>
                    </small>
                </div>
                
                <div class="mb-3">
                    <label class="form-label fw-bold">
                        <i class="bi bi-text-paragraph"></i> Mô tả chi tiết
                    </label>
                    <textarea name="description" class="form-control" rows="6"><%= (b.getDescription() != null) ? b.getDescription() : "" %></textarea>
                </div>
            </div>
        </div>

        <hr class="my-3">

        <div class="d-grid gap-2">
            <button type="submit" class="btn btn-success btn-lg fw-bold">
                <i class="bi bi-check-circle"></i> Lưu thay đổi
            </button>
            <a href="dashboard.jsp" class="btn btn-secondary">
                <i class="bi bi-x-circle"></i> Hủy bỏ
            </a>
        </div>
    </form>
    <% } else { %>
        <div class="alert alert-danger text-center">
            <i class="bi bi-exclamation-triangle"></i> 
            Không tìm thấy sách có ID = <%= idStr %>
        </div>
        <div class="text-center">
            <a href="dashboard.jsp" class="btn btn-secondary">
                <i class="bi bi-arrow-left"></i> Quay lại danh sách
            </a>
        </div>
    <% } %>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>