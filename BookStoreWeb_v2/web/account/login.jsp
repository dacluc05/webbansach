<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.User, dao.UserDAO" %>
<!DOCTYPE html>
<html>
<head>
    <title>Đăng nhập - BetaBook</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="bg-light d-flex align-items-center min-vh-100">

<%
    request.setCharacterEncoding("UTF-8");
    String username = request.getParameter("username");
    String password = request.getParameter("password");
    String errorMsg = "";

    // Kiểm tra thông báo từ trang khác
    String msgParam = request.getParameter("msg");
    if ("login_required".equals(msgParam)) {
        errorMsg = "Vui lòng đăng nhập để thực hiện chức năng này!";
    }

    if (username != null && password != null) {
        // 🔒 Regex kiểm tra định dạng (Không dấu, không khoảng trắng)
        String regex = "^[a-zA-Z0-9!@#$%^&*()_+\\-=\\[\\]{};':\"\\\\|,.<>/?]+$";

        if (!username.matches(regex) || !password.matches(regex)) {
            errorMsg = "Tên đăng nhập hoặc mật khẩu chứa ký tự không hợp lệ (có dấu hoặc khoảng trắng)!";
        } else {
            // Nếu đúng định dạng mới kiểm tra Database
            UserDAO dao = new UserDAO();
            User user = dao.checkLogin(username, password);

            if (user != null) {
                session.setAttribute("user", user);
                if ("admin".equalsIgnoreCase(user.getRole())) {
                    response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp");
                } else {
                    response.sendRedirect(request.getContextPath() + "/index.jsp");
                }
                return; 
            } else {
                errorMsg = "Sai tên đăng nhập hoặc mật khẩu!";
            }
        }
    }
%>

<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-5 col-lg-4">
            <div class="card shadow border-0 rounded-4">
                <div class="card-body p-4">
                    <div class="text-center mb-4">
                        <h3 class="fw-bold text-warning">🔐 Đăng Nhập</h3>
                        <p class="text-muted small">Chào mừng bạn quay trở lại BetaBook</p>
                    </div>

                    <% if (!errorMsg.isEmpty()) { %>
                        <div class="alert alert-danger text-center py-2" role="alert">
                            <%= errorMsg %>
                        </div>
                    <% } %>

                    <form action="<%=request.getContextPath()%>/account/login.jsp" method="post">
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Tên đăng nhập</label>
                            <input type="text" name="username" class="form-control" placeholder="Nhập username..." required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Mật khẩu</label>
                            <input type="password" name="password" class="form-control" placeholder="Nhập mật khẩu..." required>
                        </div>
                        
                        <button type="submit" class="btn btn-warning w-100 text-white fw-bold py-2 mb-3">
                            Đăng nhập
                        </button>

                        <hr class="my-3">

                        <div class="text-center">
                            <p class="text-muted mb-2">Chưa có tài khoản?</p>
                            <a href="<%=request.getContextPath()%>/account/register.jsp" class="btn btn-outline-secondary w-100">
                                Tạo tài khoản mới
                            </a>
                        </div>
                        
                        <div class="text-end mb-3">
    <a href="forgotPassword.jsp" class="text-decoration-none small text-primary">Quên mật khẩu?</a>
</div>        
                        
                        <div class="text-center mt-3">
                            <a href="<%=request.getContextPath()%>/index.jsp" class="text-decoration-none text-muted small">
                                ← Quay về trang chủ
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