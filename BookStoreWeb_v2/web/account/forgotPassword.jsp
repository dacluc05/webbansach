<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Quên mật khẩu - BetaBook</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="bg-light d-flex align-items-center min-vh-100">

<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-5 col-lg-4">
            <div class="card shadow border-0 rounded-4">
                <div class="card-body p-4">
                    <div class="text-center mb-4">
                        <h3 class="fw-bold text-primary"> Quên mật khẩu</h3>
                        <p class="text-muted small">Nhập email để hệ thống gửi lại mật khẩu mới</p>
                    </div>

                    <% 
                        String msg = (String) request.getAttribute("message");
                        String type = (String) request.getAttribute("type");
                        if (msg != null) {
                    %>
                        <div class="alert alert-<%= type %> text-center" role="alert">
                            <%= msg %>
                        </div>
                    <% } %>

                    <form action="${pageContext.request.contextPath}/forgot-password" method="post">
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Email đã đăng ký</label>
                            <input type="email" name="email" class="form-control" placeholder="name@example.com" required>
                        </div>
                        
                        <button type="submit" class="btn btn-primary w-100 fw-bold py-2 mb-3">
                             Gửi mật khẩu mới
                        </button>

                        <hr class="my-3">
                        
                        <div class="text-center">
                            <a href="${pageContext.request.contextPath}/account/login.jsp" class="text-decoration-none text-secondary small">
                                <i class="bi bi-arrow-left"></i> Quay lại Đăng nhập
                            </a>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

</body>
</html>