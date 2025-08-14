/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */

/**
 *
 * @author HP
 */

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class UserDatabase {
 Connection con ;

    public UserDatabase(Connection con) {
        this.con =   con;
    }
    
      
         
    public boolean saveUser(User userModel){
    String query = "INSERT INTO customer (username, useremail, password) VALUES (?, ?, ?)";
    
    try (PreparedStatement pst = con.prepareStatement(query)) {
        
        pst.setString(1, userModel.getName()); 
        pst.setString(2, userModel.getEmail()); 
        pst.setString(3, userModel.getPassword());
        
        System.out.println("Executing query: " + query);
        System.out.println("With values: " + userModel.getName() + ", " + userModel.getEmail() + ", " + userModel.getPassword());



        int rowsInserted = pst.executeUpdate();
        
        if (rowsInserted > 0) {
            System.out.println("User registered successfully!");
        } else {
            System.out.println("User registration failed.");
        }

        return rowsInserted > 0;
    } catch (Exception e) {
        e.printStackTrace();
        return false;
    }
    }  

    

    
}   