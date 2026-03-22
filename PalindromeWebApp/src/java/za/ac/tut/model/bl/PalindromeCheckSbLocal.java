/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/J2EE/EJB30/SessionLocal.java to edit this template
 */
package za.ac.tut.model.bl;

import javax.ejb.Local;

/**
 *
 * @author Administrator
 */
@Local
public interface PalindromeCheckSbLocal {
    public String resultsCheck(Integer nsumber) throws NumberException;
    public Integer reverseedNumber(Integer number) throws NumberException;
    
}
