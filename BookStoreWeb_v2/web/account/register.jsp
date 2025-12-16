<%@page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="dao.UserDAO"%>
<%@page import="model.User"%>
<!DOCTYPE html>
<html>
<head>
    <title>Đăng ký tài khoản - BetaBook</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="bg-light d-flex align-items-center min-vh-100">

<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-6 col-lg-5">
            <div class="card shadow border-0 rounded-4">
                <div class="card-body p-4">
                    <div class="text-center mb-4">
                        <h3 class="fw-bold text-warning">📝 Đăng ký tài khoản</h3>
                        <p class="text-muted small">Tạo tài khoản để mua sắm dễ dàng hơn</p>
                    </div>

                    <%
                        request.setCharacterEncoding("UTF-8");
                        String username = request.getParameter("username");
                        String password = request.getParameter("password");
                        String fullname = request.getParameter("fullname");
                        String email = request.getParameter("email");

                        // 👇 Thêm điều kiện kiểm tra fullname != null
                        if (username != null && password != null && fullname != null) {
                            
                            // Regex cho username/pass (không dấu, không khoảng trắng)
                            String regex = "^[a-zA-Z0-9!@#$%^&*()_+\\-=\\[\\]{};':\"\\\\|,.<>/?]+$";

                            if (!username.matches(regex)) {
                                out.print("<div class='alert alert-warning text-center'>Tên đăng nhập không được chứa dấu hoặc khoảng trắng!</div>");
                            } else if (!password.matches(regex)) {
                                out.print("<div class='alert alert-warning text-center'>Mật khẩu không được chứa dấu hoặc khoảng trắng!</div>");
                            } else if (fullname.trim().isEmpty()) { 
                                // 👇 KIỂM TRA HỌ TÊN RỖNG
                                out.print("<div class='alert alert-warning text-center'>Vui lòng nhập Họ và tên!</div>");
                            } else {
                                UserDAO dao = new UserDAO();
                                if (dao.checkUserExists(username)) {
                                    out.print("<div class='alert alert-danger text-center'><i class='bi bi-exclamation-triangle'></i> Tên đăng nhập đã tồn tại!</div>");
                                } else {
                                    User user = new User();
                                    user.setUsername(username);
                                    user.setPassword(password);
                                    user.setFullname(fullname);
                                    user.setEmail(email);

                                    if (dao.registerUser(user)) {
                                        out.print("<div class='alert alert-success text-center'><i class='bi bi-check-circle'></i> Đăng ký thành công! <br> <a href='login.jsp' class='fw-bold text-success text-decoration-underline'>Đăng nhập ngay</a></div>");
                                    } else {
                                        out.print("<div class='alert alert-danger text-center'>Có lỗi xảy ra, vui lòng thử lại!</div>");
                                    }
                                }
                            }
                        }
                    %>

                    <form action="register.jsp" method="post">
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Tên đăng nhập <span class="text-danger">*</span></label>
                            <input type="text" name="username" class="form-control" placeholder="Viết liền không dấu (vd: user123)" required>
                            <div class="form-text small">Chỉ dùng chữ không dấu, số và ký tự đặc biệt.</div>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Mật khẩu <span class="text-danger">*</span></label>
                            <input type="password" name="password" class="form-control" placeholder="Nhập mật khẩu..." required>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Họ và tên <span class="text-danger">*</span></label>
                            <input type="text" name="fullname" class="form-control" placeholder="Nhập họ tên của bạn" required>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Email</label>
                            <input type="email" name="email" class="form-control" placeholder="example@email.com">
                        </div>
                        
                        <button type="submit" class="btn btn-warning w-100 text-white fw-bold py-2 mb-3">
                            Đăng ký
                        </button>
                    </form>

                    <hr class="my-3">

                    <div class="text-center">
                        <p class="text-muted mb-2">Đã có tài khoản?</p>
                        <a href="login.jsp" class="btn btn-outline-secondary w-100">
                            Quay lại Đăng nhập
                        </a>
                    </div>
                    
                    <div class="text-center mt-3">
                        <a href="../index.jsp" class="text-decoration-none text-muted small">
                            ← Quay về trang chủ
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

</body>
</html>