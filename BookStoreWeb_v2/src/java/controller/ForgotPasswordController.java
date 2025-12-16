package controller;

import dao.UserDAO;
import java.io.IOException;
import java.util.UUID;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import util.EmailUtil;

@WebServlet(name = "ForgotPasswordController", urlPatterns = {"/forgot-password"})
public class ForgotPasswordController extends HttpServlet {

    // 🚀 TỐI ƯU: Tạo một "Hồ chứa" gồm 5 nhân viên (Thread) sẵn sàng làm việc
    // Thay vì mỗi lần gửi mail phải tuyển nhân viên mới (new Thread), ta nuôi sẵn 5 người.
    private final ExecutorService executor = Executors.newFixedThreadPool(5);

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        
        String email = request.getParameter("email");
        UserDAO dao = new UserDAO();

        // 1. Kiểm tra email
        if (!dao.checkEmailExists(email)) {
            request.setAttribute("message", "Email này chưa được đăng ký!");
            request.setAttribute("type", "danger");
            request.getRequestDispatcher("account/forgotPassword.jsp").forward(request, response);
            return;
        }

        // 2. Tạo mật khẩu mới
        String newPassword = UUID.randomUUID().toString().substring(0, 8);

        // 3. Cập nhật DB
        boolean updateSuccess = dao.updatePassword(email, newPassword);

        if (updateSuccess) {
            String subject = "Cấp lại mật khẩu - BetaBook";
            String content = "Chào bạn,\n\n"
                    + "Mật khẩu mới của bạn là: " + newPassword + "\n"
                    + "Vui lòng đăng nhập lại.\n\n"
                    + "Thân ái,\nBetaBook Team.";
            
            // 🚀 XỬ LÝ NGẦM: Giao việc gửi mail cho nhân viên trong hồ chứa
            // Code sẽ KHÔNG CHỜ việc này xong mà chạy tiếp xuống dưới ngay lập tức
            executor.submit(() -> {
                try {
                    EmailUtil.sendEmail(email, subject, content);
                    System.out.println("✅ Đã gửi mail xong cho: " + email);
                } catch (Exception e) {
                    e.printStackTrace();
                }
            });

            // ⚡ PHẢN HỒI NGAY LẬP TỨC cho người dùng
            request.setAttribute("message", "Thành công! Vui lòng kiểm tra email (bao gồm cả mục Spam).");
            request.setAttribute("type", "success");
        } else {
            request.setAttribute("message", "Lỗi hệ thống, vui lòng thử lại sau.");
            request.setAttribute("type", "danger");
        }

        request.getRequestDispatcher("account/forgotPassword.jsp").forward(request, response);
    }
    
    // Dọn dẹp khi server tắt
    @Override
    public void destroy() {
        if (executor != null) {
            executor.shutdown();
        }
        super.destroy();
    }
}