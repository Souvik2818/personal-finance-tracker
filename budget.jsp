<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="com.finance.dto.BudgetDTO" %>

<%
    List<BudgetDTO> budgets = (List<BudgetDTO>) request.getAttribute("budgets");
    Map<String, Double> expenseMap =
            (Map<String, Double>) request.getAttribute("expenseMap");
    String status = request.getParameter("status");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Budget Management</title>

    <style>
        body {
            margin: 0;
            font-family: "Segoe UI", Arial, sans-serif;
            background: #f4f6fb;
            color: #333;
        }

        .container {
            max-width: 1100px;
            margin: 40px auto;
            background: #ffffff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 6px 20px rgba(0,0,0,0.08);
        }

        h2 {
            margin-bottom: 20px;
        }

        .form-box {
            margin-bottom: 35px;
        }

        .form-row {
            display: flex;
            gap: 15px;
            margin-bottom: 15px;
        }

        input, select {
            padding: 10px;
            font-size: 14px;
            width: 100%;
            border-radius: 6px;
            border: 1px solid #ccc;
        }

        .btn {
            background: #4f5bd5;
            color: white;
            border: none;
            padding: 12px 20px;
            border-radius: 6px;
            font-size: 14px;
            cursor: pointer;
        }

        .btn:hover {
            background: #3f4ad8;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th, td {
            padding: 14px;
            border-bottom: 1px solid #ddd;
            font-size: 14px;
        }

        th {
            background: #4f5bd5;
            color: white;
            text-align: left;
        }

        .success {
            background: #e6f4ea;
            color: #1e7e34;
            padding: 12px;
            border-radius: 6px;
            margin-bottom: 20px;
        }

        .progress-bar {
            background: #eee;
            border-radius: 6px;
            height: 12px;
            width: 100%;
        }

        .progress-fill {
            height: 12px;
            border-radius: 6px;
        }

        .back {
            margin-top: 25px;
        }

        .back a {
            text-decoration: none;
            color: #4f5bd5;
            font-weight: 600;
        }
    </style>
</head>

<body>

<div class="container">

    <h2>Set Monthly Budget</h2>

    <% if ("success".equals(status)) { %>
        <div class="success">Budget saved successfully.</div>
    <% } %>

    <!-- Budget Form -->
    <div class="form-box">
        <form action="setBudget" method="post">

            <div class="form-row">
                <select name="category" required>
                    <option value="">Select Category</option>
                    <option value="Food">Food</option>
                    <option value="Transport">Transport</option>
                    <option value="Shopping">Shopping</option>
                    <option value="Bills">Bills</option>
                    <option value="Entertainment">Entertainment</option>
                    <option value="Health">Health</option>
                    <option value="Education">Education</option>
                    <option value="Other">Other</option>
                </select>

                <input type="number" step="0.01" name="amount" placeholder="Budget Amount" required>
            </div>

            <div class="form-row">
                <select name="month" required>
                    <option value="">Select Month</option>
                    <option value="1">January</option>
                    <option value="2">February</option>
                    <option value="3">March</option>
                    <option value="4">April</option>
                    <option value="5">May</option>
                    <option value="6">June</option>
                    <option value="7">July</option>
                    <option value="8">August</option>
                    <option value="9">September</option>
                    <option value="10">October</option>
                    <option value="11">November</option>
                    <option value="12">December</option>
                </select>

                <select name="year" required>
                    <option value="">Select Year</option>
                    <option value="2026">2026</option>
                    <option value="2027">2027</option>
                    <option value="2028">2028</option>
                </select>
            </div>

            <button class="btn" type="submit">Save Budget</button>
        </form>
    </div>

    <h3>View Budget By Month</h3>

<form method="get" action="budget" style="margin-bottom:20px; display:flex; gap:10px;">

    <select name="month">
        <option value="">Select Month</option>
        <option value="1">January</option>
        <option value="2">February</option>
        <option value="3">March</option>
        <option value="4">April</option>
        <option value="5">May</option>
        <option value="6">June</option>
        <option value="7">July</option>
        <option value="8">August</option>
        <option value="9">September</option>
        <option value="10">October</option>
        <option value="11">November</option>
        <option value="12">December</option>
    </select>

    <select name="year">
        <option value="">Select Year</option>
        <option value="2026">2026</option>
        <option value="2027">2027</option>
        <option value="2028">2028</option>
    </select>

    <button class="btn" type="submit">View</button>

</form>

    <!-- Budget Tracking -->
    <h2>Budget Tracking</h2>

    <table>
        <tr>
            <th>Category</th>
            <th>Budget</th>
            <th>Spent</th>
            <th>Progress</th>
        </tr>

        <%
            if (budgets != null && !budgets.isEmpty()) {
                for (BudgetDTO b : budgets) {

                    double spent = 0;
                    if (expenseMap != null && expenseMap.containsKey(b.getCategory())) {
                        spent = expenseMap.get(b.getCategory());
                    }

                    double percent = (spent / b.getAmount()) * 100;
                    if (percent > 100) percent = 100;

                    String color = spent > b.getAmount() ? "#e53935" : "#4f5bd5";
        %>
        <tr>
            <td><%= b.getCategory() %></td>
            <td><%= b.getAmount() %></td>
            <td><%= spent %></td>
            <td>
                <div class="progress-bar">
                    <div class="progress-fill"
                         style="width:<%= percent %>%; background:<%= color %>;">
                    </div>
                </div>
                <small><%= (int) percent %>%</small>
            </td>
        </tr>
        <%
                }
            } else {
        %>
        <tr>
            <td colspan="4" style="text-align:center;">No budgets set.</td>
        </tr>
        <%
            }
        %>
    </table>

    <div class="back">
        <a href="dashboard">Back to Dashboard</a>
    </div>

</div>

</body>
</html>