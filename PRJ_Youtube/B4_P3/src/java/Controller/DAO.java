package Controller;

import Dal.DBContext;
import Model.Category;
import Model.Products;
import java.util.ArrayList;
import java.util.List;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class DAO extends DBContext {

    public List<Category> getCategories() {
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
    
    public List<Products> getProductsByCid(int cid){
         List<Products> productList = new ArrayList<>();
         String sql = "SELECT * FROM Products WHERE 1 = 1";
         
         if(cid != 0){
             sql += " AND cid=" +cid;
         }
         
         try{
             PreparedStatement ps = connection.prepareStatement(sql);
             //ps.setInt(1, cid);
             ResultSet rs = ps.executeQuery();
             while(rs.next()){
                 Products p = new Products();
                 
                 p.setId(rs.getString("id"));
                 p.setName(rs.getString("name"));
                 p.setQuantity(rs.getInt("quantity"));
                 p.setPrice(rs.getDouble("price"));
                 p.setReleaseDate(rs.getString("releaseDate"));
                 p.setDescribe( rs.getString("describe"));
                 p.setImage(rs.getString("image"));
                 Category c = getCategoryById(rs.getInt("cid"));
                 p.setCategory(c);
                 productList.add(p);
             }
         }catch(Exception e){
             System.out.println(e);
         }
         return productList;
    }
    
    public Category getCategoryById(int id){
        String sql = "SELECT * FROM Categories WHERE id=?";
        
        try{
            PreparedStatement ps = connection.prepareStatement(sql);
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if(rs.next()){
                Category c = new Category(rs.getInt("id"), rs.getString("name"), rs.getString("describe"));
                return c;
            }
        }catch(Exception e){
            System.out.println(e);
        }
        return null;
    }
    
    public static void main(String[] args) {
        DAO d = new DAO();
        List<Category> list = d.getCategories();
        
        for (Category c : list) {
            System.out.println(c.getName());
        }
    }
}
