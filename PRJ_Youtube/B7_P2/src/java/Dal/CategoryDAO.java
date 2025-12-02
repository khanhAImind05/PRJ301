package Dal;

import Model.Category;
import java.util.ArrayList;
import java.util.List;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class CategoryDAO extends DBContext {

    // read all record in category table
    public List<Category> getCategory() {
        List<Category> categoryList = new ArrayList<>();
        String sql = "SELECT * FROM Categories";
        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                categoryList.add(new Category(rs.getInt("id"), rs.getString("name"), rs.getString("describe")));
            }
            rs.close();
        } catch (Exception e) {
            System.out.println(e);
        }
        return categoryList;
    }

    // insert a category
    public void insert(Category c) {
        String sql = "INSERT INTO [dbo].[Categories]\n"
                + "           ([ID]\n"
                + "           ,[name]\n"
                + "           ,[describe])\n"
                + "     VALUES\n"
                + "           (?,?,?)";
        String sql1 = "INSERT INTO Categories VALUES (?, ?, ?')";
        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ps.setInt(1, c.getId());
            ps.setString(2, c.getName());
            ps.setString(3, c.getDescribe());

            ps.executeUpdate();
        } catch (Exception e) {
            System.out.println(e);
        }
    }

    public Category getCategoryById(int id) {
        String sql = "SELECT * FROM Categories WHERE id = ?";
        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                Category c = new Category(rs.getInt("id"),
                        rs.getString("name"),
                        rs.getString("describe"));
                return c;
            }
        } catch (Exception e) {
            System.out.println(e);
        }
        return null;
    }

    // delete a category
    public void deleteCategory(int id) {
        String sql = "DELETE FROM Categories WHERE id=?";
        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ps.setInt(1, id);
            ps.execute();
        } catch (Exception e) {

        }
    }

    // update a category
    public void updateCategory(Category c) {
        String sql = "UPDATE [dbo].[Categories]\n"
                + "   SET [name] = ? \n"
                + "      ,[describe] = ?\n"
                + " WHERE id = ?";
        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ps.setString(1, c.getName());
            ps.setString(2, c.getDescribe());
            ps.setInt(3, c.getId());
            ps.executeUpdate();
        } catch (Exception e) {
            System.out.println(e);
        }
    }

    public static void main(String[] args) {
        CategoryDAO c = new CategoryDAO();
        List<Category> list = c.getCategory();

        System.out.println(list.get(0).getName());
    }
}
