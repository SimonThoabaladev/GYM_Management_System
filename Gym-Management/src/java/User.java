
import java.io.Serializable;



/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */

/**
 *
 * @author HP
 */
public class User implements Serializable {
    
    String id;
    String name;
    String email;
    String password;
    

    public User() {
    }

    public User(String id, String name, String email, String password) {
        
        this.name = name;
        this.email = email;
        this.password = password;
        this.id = id;
    }






    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPassword() {
        return password;
    }
    
    /**
     *
     * @return
     */
    public String getID() {
        return id;
    }

    public void setPassword(String password) {
        this.password = password;
    }
    
}
    

