package com.javatpoint.dao;

import java.sql.ResultSet;
import java.sql.SQLException;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import com.javatpoint.beans.User;

public class UserDao {
    private JdbcTemplate template;

    public void setTemplate(JdbcTemplate template) {
        this.template = template;
    }

    public User validateUser(String email, String password) {
        String sql = "SELECT * FROM user WHERE user_email=? AND user_password=?";
        try {
            return template.queryForObject(sql, new Object[]{email, password}, new RowMapper<User>() {
                public User mapRow(ResultSet rs, int row) throws SQLException {
                    User user = new User();
                    user.setId(rs.getInt("id"));
                    user.setUserName(rs.getString("user_name"));
                    user.setUserEmail(rs.getString("user_email"));
                    user.setUserPassword(rs.getString("user_password"));
                    return user;
                }
            });
        } catch (Exception e) {
            return null;
        }
    }
    public int registerUser(User user) {
        String sql = "INSERT INTO user(user_name, user_email, user_password) VALUES(?,?,?)";
        try {
            return template.update(sql, user.getUserName(), user.getUserEmail(), user.getUserPassword());
        } catch (Exception e) {
            return 0;
        }
    }

    public boolean emailExists(String email) {
        String sql = "SELECT COUNT(*) FROM user WHERE user_email=?";
        int count = template.queryForObject(sql, Integer.class, email);
        return count > 0;
    }
}