package com.atuluttam.jsp_front_end_2_calculator;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class HomeController {

    @GetMapping("/")
    public String calculatorHome() {
        return "calculatorhome1"; //  calculatorhome1.jsp
    }

    @PostMapping("/calculate")
    public String calculate(
            @RequestParam("number1") double number1,
            @RequestParam("number2") double number2,
            @RequestParam("operation") String operation,
            Model model) {

        double result = 0;
        String resultStr = "";
        boolean hasError = false;

        try {
            switch (operation)
            {
                case "add":
                    result = number1 + number2;
                    resultStr = number1 + " + " + number2 + " = " + result;
                    break;
                case "subtract":
                    result = number1 - number2;
                    resultStr = number1 + " - " + number2 + " = " + result;
                    break;
                case "multiply":
                    result = number1 * number2;
                    resultStr = number1 + " × " + number2 + " = " + result;
                    break;
                case "divide":
                    if (number2 == 0) {
                        model.addAttribute("error", "Division by zero is not allowed!");
                        hasError = true;
                    } else {
                        result = number1 / number2;
                        resultStr = number1 + " ÷ " + number2 + " = " + result;
                    }
                    break;
                default:
                    model.addAttribute("error", "Invalid operation");
                    hasError = true;
            }

            if (!hasError) {
                model.addAttribute("result", resultStr);
            }
        } catch (Exception e) {
            model.addAttribute("error", "Invalid input. Please enter valid numbers.");
        }

       return "calculatorhome1"; // Return to same page
    }
}