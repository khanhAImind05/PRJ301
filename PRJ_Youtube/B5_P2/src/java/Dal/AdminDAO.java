package Dal;

import Dal.DBContext;
import Model.Admin;
import java.util.ArrayList;
import java.util.List;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class AdminDAO extends DBContext {
    
    public Admin checkAccount(String userName, String password){
        String sql = "SELECT * FROM Admin WHERE Username=? AND Password=?";
        
        try{
            PreparedStatement ps = connection.prepareStatement(sql);
            ps.setString(1, userName);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();
            if(rs.next()){
                return new Admin(rs.getString("Username"), rs.getString("Password"), rs.getInt("role"));
            }
        }catch(SQLException e){
            System.out.println(e);
        }
        return null;
    }

    public List<Admin> getAdmins() {
        List<Admin> adminList = new ArrayList<>();

        String sql = "SELECT * FROM Admin";

        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Admin a = new Admin();
                a.setUserName(rs.getString("Username"));
                a.setPassword(rs.getString("Password"));
                a.setRole(rs.getInt("role"));
                adminList.add(a);
            }
            rs.close();
        } catch (SQLException e) {
            System.out.println(e);
        }
        return adminList;
    }
    
    public static void main(String[] args) {
        AdminDAO d = new AdminDAO();
        List<Admin> list = d.getAdmins();
        
        System.out.println(list.get(0).getPassword());
    }
}
