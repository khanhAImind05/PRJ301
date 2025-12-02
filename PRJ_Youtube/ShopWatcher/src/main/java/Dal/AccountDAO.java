package Dal;

import com.watchercompany.shopwatcher.Model.Account;
import jakarta.persistence.*;

public class AccountDAO {
    private static final EntityManagerFactory emf = Persistence.createEntityManagerFactory("watcherManager");
    
    public void createAccount(Account account){
        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();
        
        try{
            tx.begin();
            em.persist(account);
            tx.commit();
        }catch(Exception e){
            if(tx.isActive()) tx.rollback();
            System.out.println(e);
        } finally{
            em.close();
        }
    }
    
    public Account findByUserName(String userName){
        EntityManager em = emf.createEntityManager();
        
        try{
            return em.createQuery("SELECT a FROM Account WHERE username=:u", Account.class)
                    .setParameter("u", userName)
                    .getResultStream()
                    .findFirst()
                    .orElse(null);
        }finally{
            em.close();
        }
    }
}
