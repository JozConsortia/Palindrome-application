/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/J2EE/EJB30/StatelessEjbClass.java to edit this template
 */
package za.ac.tut.model.bl;

import javax.ejb.Stateless;

/**
 *
 * @author Administrator
 */
@Stateless
public class PalindromeCheckSb implements PalindromeCheckSbLocal {

    @Override
    public String resultsCheck(Integer number) throws NumberException {
        String results= "";
        
        if(hasThreeDigits(number)){
            int original = number;
            int reversed = 0;

            while(number != 0){
                int digit = number % 10;

                reversed = reversed * 10 + digit;

                number = number / 10;
            }

            if(original == reversed){
                results = "Palindrome";
            }else{
                results = " Not a Palindrome";
            }
        }else{
            throw new NumberException(number + " has more than 3 values.");
        }
        
        return results;
        
    }  

    @Override
    public Integer reverseedNumber(Integer number) throws NumberException{
        int reversed = 0;
        
        if(hasThreeDigits(number)){
                    
            while(number != 0){
                int digit = number % 10;
                reversed = reversed * 10 + digit;
                number = number / 10;
            }
        
        }else{
            throw new NumberException(number +" has more than 3 values.");
        }
        return reversed;
    }
    
    public static boolean hasThreeDigits(int n) {
        return Math.abs(n) >= 100 && Math.abs(n) <= 999;
    }

}
