<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="dao.ContactDAO"%>
<%@page import="model.Contact"%>
<%@page import="model.User"%>


<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("account/login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Liên hệ - BetaBook</title>
    <meta charset="UTF-8">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css">

</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="card shadow p-4">
        <h3 class="text-center text-warning mb-4">Liên hệ với BetaBook</h3>

        <form action="contact.jsp" method="post">
            <div class="mb-3">
                <label class="form-label">Họ tên</label>
                <input type="text" name="fullname" class="form-control" value="<%= user.getFullname() %>" readonly>
            </div>
            <div class="mb-3">
                <label class="form-label">Email</label>
                <input type="email" name="email" class="form-control" value="<%= user.getEmail() %>" readonly>
            </div>
            <div class="mb-3">
                <label class="form-label">Nội dung liên hệ</label>
                <textarea name="message" class="form-control" rows="4" required></textarea>
            </div>
            <button type="submit" class="btn btn-warning w-100 text-white">Gửi liên hệ</button>
        </form>

        <%
            String msg = request.getParameter("message");
            if (msg != null && !msg.isEmpty()) {
                Contact contact = new Contact(user.getFullname(), user.getEmail(), msg);
                ContactDAO dao = new ContactDAO();
                if (dao.saveMessage(user.getFullname(), user.getEmail(), msg)) {
    out.print("<div class='alert alert-success mt-3 text-center'>Cảm ơn bạn đã liên hệ! Chúng tôi sẽ phản hồi sớm nhất.</div>");
    // ✅ Tự động chuyển về trang chủ sau 1.5 giây
    out.print("<script>setTimeout(function(){ window.location.href='index.jsp'; }, 1500);</script>");
} else {
    out.print("<div class='alert alert-danger mt-3 text-center'>Đã xảy ra lỗi, vui lòng thử lại.</div>");
}

            }
        %>
    </div>
</div>

</body>
</html>
