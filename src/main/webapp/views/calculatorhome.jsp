<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Calculator</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; background: #f0f0f0; }
        .container { max-width: 500px; margin: auto; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 0 10px rgba(0,0,0,0.1); }
        h1 { text-align: center; color: #333; }
        label { font-weight: bold; }
        input, select { width: 100%; padding: 10px; margin: 10px 0; border: 1px solid #ccc; border-radius: 5px; }
        input[type="submit"] { background: #007bff; color: white; font-size: 18px; cursor: pointer; }
        input[type="submit"]:hover { background: #0056b3; }
        .result { margin-top: 20px; padding: 15px; background: #e7f3ff; border-radius: 5px; font-size: 20px; text-align: center; }
        .error { color: red; background: #ffe6e6; }
    </style>
</head>
<body>
<div class="container">
    <h1>Simple Calculator</h1>

    <form action="/calculate" method="post">
        <label for="number1">Number 1:</label>
        <input type="number" step="any" id="number1" name="number1" value="${param.number1}" required>

        <label for="number2">Number 2:</label>
        <input type="number" step="any" id="number2" name="number2" value="${param.number2}" required>

        <label for="operation">Operation:</label>
        <select id="operation" name="operation">
            <option value="add" ${param.operation == 'add' ? 'selected' : ''}>Add</option>
            <option value="subtract" ${param.operation == 'subtract' ? 'selected' : ''}>Subtract</option>
            <option value="multiply" ${param.operation == 'multiply' ? 'selected' : ''}>Multiply</option>
            <option value="divide" ${param.operation == 'divide' ? 'selected' : ''}>Divide</option>
        </select>

        <input type="submit" value="Calculate">
    </form>

    <!-- Display result or error -->
    <c:if test="${not empty result}">
        <div class="result">
            Result: <strong>${result}</strong>
        </div>
    </c:if>

    <c:if test="${not empty error}">
        <div class="result error">
            Error: <strong>${error}</strong>
        </div>
    </c:if>
</div>
</body>
</html>