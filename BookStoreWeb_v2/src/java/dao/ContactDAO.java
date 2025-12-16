package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class ContactDAO {

    public boolean saveMessage(String name, String email, String message) {
        boolean success = false;
        try {
            Connection conn = DBConnect.getConnection();
            String sql = "INSERT INTO contact_messages (name, email, message) VALUES (?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, message);

            int row = ps.executeUpdate();
            success = row > 0;
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return success;
    }
}

