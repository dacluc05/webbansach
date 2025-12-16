package util;

import java.util.Date;
import java.util.Properties;
import javax.mail.Authenticator;
import javax.mail.Message;
import javax.mail.PasswordAuthentication;
import javax.mail.Session;
import javax.mail.Transport;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeMessage;

public class EmailUtil {

    public static void sendEmail(String toEmail, String subject, String body) {
        try {
            // 1. Cấu hình gửi mail
            final String fromEmail = "dacluc205@gmail.com"; 
            final String password = "pscaumbssoormosa"; 

            Properties props = new Properties();
            props.put("mail.smtp.host", "smtp.gmail.com");
            props.put("mail.smtp.port", "587"); 
            props.put("mail.smtp.auth", "true");
            props.put("mail.smtp.starttls.enable", "true");
            
            // 👇 DÒNG QUAN TRỌNG ĐỂ SỬA LỖI PKIX 👇
            // Dòng này bảo Java hãy tin tưởng chứng chỉ của Gmail, đừng chặn nữa
            props.put("mail.smtp.ssl.trust", "smtp.gmail.com");
            
            // Thêm timeout để tránh treo nếu mạng lag
            props.put("mail.smtp.connectiontimeout", "10000");
            props.put("mail.smtp.timeout", "10000");

            // 2. Tạo phiên làm việc
            Authenticator auth = new Authenticator() {
                @Override
                protected PasswordAuthentication getPasswordAuthentication() {
                    return new PasswordAuthentication(fromEmail, password);
                }
            };
            
            Session session = Session.getInstance(props, auth);

            // 3. Tạo nội dung
            MimeMessage msg = new MimeMessage(session);
            msg.addHeader("Content-type", "text/HTML; charset=UTF-8");
            msg.addHeader("format", "flowed");
            msg.addHeader("Content-Transfer-Encoding", "8bit");

            msg.setFrom(new InternetAddress(fromEmail, "BetaBook Support"));
            msg.setReplyTo(InternetAddress.parse(fromEmail, false));
            msg.setSubject(subject, "UTF-8");
            msg.setText(body, "UTF-8");
            msg.setSentDate(new Date());
            msg.setRecipients(Message.RecipientType.TO, InternetAddress.parse(toEmail, false));

            // 4. Gửi
            Transport.send(msg);
            System.out.println("✅ Gửi email thành công!");

        } catch (Exception e) {
            System.err.println("❌ Gửi email thất bại: " + e.getMessage());
            e.printStackTrace();
        }
    }
}