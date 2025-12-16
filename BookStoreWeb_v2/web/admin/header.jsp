<%@ page contentType="text/html; charset=UTF-8" %>
<nav style="background:#333;color:white;padding:10px;">
  <span style="font-weight:bold;">📚 ADMIN DASHBOARD</span>
  <a href="dashboard.jsp" style="color:white;margin:0 15px;">Trang chủ</a>
  <a href="addBook.jsp" style="color:white;margin:0 15px;">Thêm Sách</a>
  <a href="manageCategory.jsp" style="color:white;margin:0 15px;">Danh mục</a>
  <a href="../index.jsp" style="color:white;margin-left:30px;">🏠 Về Trang Người Dùng</a>
  <a href="<%= request.getContextPath() %>/account/logout.jsp" style="color:white;float:right;">Đăng xuất</a>

</nav>
<hr>

