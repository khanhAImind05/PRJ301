
package Model;

import java.io.Serializable;

public class Math implements Serializable {
    private String num1 = "", num2 = "", op = "";
    
    public Math(){}

    public Math(String num1, String num2, String op) {
        this.num1 = num1;
        this.num2 = num2;
        this.op = op;
    }

    public String getNum1() {
        return num1;
    }

    public void setNum1(String num1) {
        this.num1 = num1;
    }

    public String getNum2() {
        return num2;
    }

    public void setNum2(String num2) {
        this.num2 = num2;
    }

    public String getOp() {
        return op;
    }

    public void setOp(String op) {
        this.op = op;
    }
    
    public String getResult(){
        String result = "";
        double number1 = 0;
        double number2 = 0;
        try{
            number1 = Double.parseDouble(num1);
            number2 = Double.parseDouble(num2);
        }catch(Exception e){
            result = "Error input";
            System.out.println(e);
        }
        
        switch(op){
            case "+": result ="Sum: " + (number1 + number2); break;
            case "-": result ="Minus: " + (number1 - number2); break;
            case "*": result ="Multiply: " + (number1 * number2); break;
            case "/": if(number2 != 0){
                result ="Divide: " + (number1 / number2);
            }else{ 
               result = "Cannot divide by zero";
            }break;
        }
        return result;
    }
}
