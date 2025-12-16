<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.BookDAO, model.Book" %>
<% request.setCharacterEncoding("UTF-8"); %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thêm sách mới - BetaBook Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body class="bg-light">

<%
    String message = "";
    String alertType = "";
    
    if (request.getParameter("title") != null) {
        try {
            Book b = new Book();
            b.setTitle(request.getParameter("title"));
            b.setAuthor(request.getParameter("author"));
            b.setPrice(Double.parseDouble(request.getParameter("price")));
            b.setImage(request.getParameter("image"));
            b.setCategoryId(Integer.parseInt(request.getParameter("category_id")));
            b.setDescription(request.getParameter("description"));
            
            // Lấy số lượng tồn kho
            int qty = Integer.parseInt(request.getParameter("quantity"));
            b.setQuantity(qty);
            
            BookDAO dao = new BookDAO();
            if (dao.addBook(b)) {
                response.sendRedirect("dashboard.jsp");
                return;
            } else {
                message = "Thêm sách thất bại!";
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
    <h3 class="text-center text-success fw-bold mb-4">
        <i class="bi bi-plus-circle"></i> Thêm sách mới vào kho
    </h3>
    
    <% if (!message.isEmpty()) { %>
        <div class="alert alert-<%= alertType %> alert-dismissible fade show">
            <%= message %>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    <% } %>
    
    <form method="post" class="card p-4 shadow-sm">
        <div class="row">
            <!-- Cột trái -->
            <div class="col-md-6">
                <div class="mb-3">
                    <label class="form-label fw-bold">
                        <i class="bi bi-book"></i> Tên sách <span class="text-danger">*</span>
                    </label>
                    <input type="text" name="title" class="form-control" 
                           placeholder="Nhập tên sách..." required>
                </div>
                
                <div class="mb-3">
                    <label class="form-label fw-bold">
                        <i class="bi bi-person"></i> Tác giả <span class="text-danger">*</span>
                    </label>
                    <input type="text" name="author" class="form-control" 
                           placeholder="Nhập tên tác giả..." required>
                </div>
                
                <div class="mb-3">
                    <label class="form-label fw-bold">
                        <i class="bi bi-tag"></i> Giá bán (VNĐ) <span class="text-danger">*</span>
                    </label>
                    <input type="number" name="price" class="form-control" 
                           placeholder="Ví dụ: 50000" step="1000" min="0" required>
                </div>
                
                <div class="mb-3">
                    <label class="form-label fw-bold">
                        <i class="bi bi-image"></i> Ảnh bìa (Tên file)
                    </label>
                    <input type="text" name="image" class="form-control" 
                           placeholder="Ví dụ: book1.jpg">
                    <small class="text-muted">File ảnh phải có trong thư mục /images/</small>
                </div>
            </div>
            
            <!-- Cột phải -->
            <div class="col-md-6">
                <div class="mb-3">
                    <label class="form-label fw-bold">
                        <i class="bi bi-folder"></i> Danh mục (ID) <span class="text-danger">*</span>
                    </label>
                    <input type="number" name="category_id" class="form-control" 
                           placeholder="Ví dụ: 1" min="1" required>
                    <small class="text-muted">1=Văn học, 2=Kỹ năng, 3=Thiếu nhi, v.v.</small>
                </div>
                
                <div class="mb-3">
                    <label class="form-label fw-bold text-primary">
                        <i class="bi bi-box-seam"></i> Số lượng nhập kho <span class="text-danger">*</span>
                    </label>
                    <input type="number" name="quantity" class="form-control border-primary" 
                           value="100" min="0" required>
                    <small class="text-primary fw-semibold">Số lượng sách có sẵn để bán</small>
                </div>
                
                <div class="mb-3">
                    <label class="form-label fw-bold">
                        <i class="bi bi-text-paragraph"></i> Mô tả chi tiết
                    </label>
                    <textarea name="description" class="form-control" rows="6" 
                              placeholder="Nhập mô tả về nội dung sách..."></textarea>
                </div>
            </div>
        </div>
        
        <hr class="my-3">
        
        <div class="d-grid gap-2">
            <button type="submit" class="btn btn-success btn-lg fw-bold">
                <i class="bi bi-check-circle"></i> Thêm sách vào kho
            </button>
            <a href="dashboard.jsp" class="btn btn-secondary">
                <i class="bi bi-x-circle"></i> Hủy bỏ
            </a>
        </div>
    </form>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>