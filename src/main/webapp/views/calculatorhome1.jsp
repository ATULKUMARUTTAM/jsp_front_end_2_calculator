<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Simple Calculator</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 40px;
            background: #f0f0f0;
        }
        .container {
            max-width: 500px;
            margin: auto;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        h1 { text-align: center; color: #333; }
        label { font-weight: bold; display: block; margin: 15px 0 5px; }
        input[type="number"] {
            width: 100%;
            padding: 12px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 16px;
        }
        .buttons {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 15px;
            margin-top: 30px;
        }
        .buttons button {
            padding: 15px;
            font-size: 18px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            color: white;
            font-weight: bold;
        }
        .add { background: #28a745; }
        .subtract { background: #ffc107; color: #000; }
        .multiply { background: #17a2b8; }
        .divide { background: #dc3545; }
        .buttons button:hover { opacity: 0.9; }
        .result {
            margin-top: 30px;
            padding: 20px;
            background: #e7f3ff;
            border-radius: 8px;
            font-size: 22px;
            text-align: center;
            font-weight: bold;
        }
        .error {
            background: #ffe6e6;
            color: red;
        }
    </style>
</head>
<body>
<div class="container">
    <h1>Simple Calculator</h1>

    <form action="/calculate" method="post">
        <label>Number 1:</label>
        <input type="number" step="any" name="number1" value="${param.number1}" required>

        <label>Number 2:</label>
        <input type="number" step="any" name="number2" value="${param.number2}" required>

        <!-- Hidden field to send operation -->
        <input type="hidden" name="operation" id="operation" value="">

        <div class="buttons">
            <button type="submit" class="add" onclick="document.getElementById('operation').value='add'">
                ➕ Add
            </button>
            <button type="submit" class="subtract" onclick="document.getElementById('operation').value='subtract'">
                ➖ Subtract
            </button>
            <button type="submit" class="multiply" onclick="document.getElementById('operation').value='multiply'">
                ✖ Multiply
            </button>
            <button type="submit" class="divide" onclick="document.getElementById('operation').value='divide'">
                ➗ Divide
            </button>
        </div>
    </form>

    <!-- Result Display -->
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