<%@ page import="com.finance.dto.UserDTO" %>
<%
    UserDTO user = (UserDTO) request.getAttribute("user");
    String expenseStatus = (String) request.getAttribute("expenseStatus");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Dashboard</title>

    <style>
        body {
            margin: 0;
            font-family: "Segoe UI", Arial, sans-serif;
            background-color: #f4f6fb;
            color: #333;
        }

        .container {
            max-width: 1000px;
            margin: 40px auto;
            padding: 0 20px;
        }

        /* Header */
        .header {
            background: #4f5bd5;
            color: #fff;
            padding: 25px;
            border-radius: 8px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .header h2 {
            margin: 0;
            font-weight: 500;
        }

        .header p {
            margin: 5px 0 0;
            font-size: 14px;
            opacity: 0.9;
        }

        /* Logout button */
        .logout-btn {
            background: #ffffff;
            color: #4f5bd5;
            padding: 8px 16px;
            border-radius: 5px;
            text-decoration: none;
            font-size: 14px;
            font-weight: 600;
            transition: background 0.2s ease;
        }

        .logout-btn:hover {
            background: #e6e9ff;
        }

        /* Success message */
        .success {
            background: #e6f4ea;
            color: #1e7e34;
            padding: 12px;
            border-radius: 6px;
            margin-top: 20px;
            text-align: center;
            font-size: 14px;
            font-weight: 500;
        }

        /* Cards */
        .cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 20px;
            margin-top: 35px;
        }

        .card {
            background: #ffffff;
            padding: 30px 20px;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
            text-align: center;
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        .card:hover {
            transform: translateY(-4px);
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.12);
        }

        .card a {
            text-decoration: none;
            color: #4f5bd5;
            font-size: 16px;
            font-weight: 600;
        }
    </style>
</head>

<body>

<div class="container">

    <!-- Header -->
    <div class="header">
        <div>
            <h2>Welcome, <%= user.getName() %></h2>
            <p>Personal Finance Tracker Dashboard</p>
        </div>
        <a href="logout" class="logout-btn">Logout</a>
    </div>

    <!-- Success message -->
    <% if ("success".equals(expenseStatus)) { %>
        <div class="success">
            Expense added successfully.
        </div>
    <% } %>


<% if ("success".equals(request.getParameter("income"))) { %>
    <div class="success">
        Income added successfully.
    </div>
<% } %>

    <!-- Action cards -->
    <div class="cards">
        <div class="card">
            <a href="add-expense.html">Add Expense</a>
        </div>
        <div class="card">
            <a href="add-income.html">Add Income</a>
        </div>
        <div class="card">
        <a href="transactions">View Transactions</a>
        </div>
        <div class="card">
        <a href="budget">Set Budget</a>
        </div>
    </div>

</div>

</body>
</html>