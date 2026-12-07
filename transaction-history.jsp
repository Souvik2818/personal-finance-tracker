<%@ page import="java.util.List" %>
<%@ page import="com.finance.dto.TransactionDTO" %>

<%
    List<TransactionDTO> transactions =
        (List<TransactionDTO>) request.getAttribute("transactions");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Transaction History</title>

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

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th, td {
            padding: 14px 12px;
            border-bottom: 1px solid #e0e0e0;
            font-size: 14px;
        }

        th {
            background: #4f5bd5;
            color: #ffffff;
            text-align: left;
        }

        td.amount {
            text-align: right;
            font-weight: 600;
        }

        .type-badge {
            padding: 4px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            display: inline-block;
        }

        .income {
            background: #e6f4ea;
            color: #1e7e34;
        }

        .expense {
            background: #fdecea;
            color: #c62828;
        }

        tr:hover {
            background: #f7f9ff;
        }

        .filter-form {
            margin-bottom: 20px;
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
        }

        .filter-form select,
        .filter-form input {
            padding: 8px;
        }

        .filter-form button {
            padding: 8px 15px;
            background: #4f5bd5;
            color: white;
            border: none;
            border-radius: 5px;
        }

        .footer {
            margin-top: 25px;
        }

        .back-btn {
            text-decoration: none;
            background: #4f5bd5;
            color: #ffffff;
            padding: 10px 18px;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 600;
        }
    </style>
</head>

<body>

<div class="container">

    <h2>Transaction History</h2>

    <!-- FILTER FORM -->
    <form method="get" action="transactions" class="filter-form">

        <select name="type">
            <option value="">All Types</option>
            <option value="INCOME">Income</option>
            <option value="EXPENSE">Expense</option>
        </select>

        <select name="month">
            <option value="">All Months</option>
            <option value="1">Jan</option>
            <option value="2">Feb</option>
            <option value="3">Mar</option>
            <option value="4">Apr</option>
            <option value="5">May</option>
            <option value="6">Jun</option>
            <option value="7">Jul</option>
            <option value="8">Aug</option>
            <option value="9">Sep</option>
            <option value="10">Oct</option>
            <option value="11">Nov</option>
            <option value="12">Dec</option>
        </select>

        <input type="text" name="categorySearch" placeholder="Search category/source">

        <input type="text" name="keyword" placeholder="Search description">

        <button type="submit">Filter</button>

    </form>

    <table>
        <tr>
            <th>Date</th>
            <th>Type</th>
            <th>Category / Source</th>
            <th>Description</th>
            <th style="text-align:right;">Amount</th>
        </tr>

        <%
            if (transactions != null && !transactions.isEmpty()) {
                for (TransactionDTO t : transactions) {
        %>
        <tr>
            <td><%= t.getDate() %></td>
            <td>
                <span class="type-badge <%= t.getType().equals("INCOME") ? "income" : "expense" %>">
                    <%= t.getType() %>
                </span>
            </td>
            <td><%= t.getCategory() %></td>
            <td><%= t.getDescription() == null ? "-" : t.getDescription() %></td>
            <td class="amount"><%= t.getAmount() %></td>
        </tr>
        <%
                }
            } else {
        %>
        <tr>
            <td colspan="5" style="text-align:center; padding:20px;">
                No transactions found.
            </td>
        </tr>
        <%
            }
        %>
    </table>

    <div class="footer">
        <a href="dashboard" class="back-btn">Back to Dashboard</a>
    </div>

</div>

</body>
</html>