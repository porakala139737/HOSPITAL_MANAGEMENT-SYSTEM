
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Bill Form - Hospital Management</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f2f6fc;
            margin: 0;
            padding: 30px;
        }
        .container {
            max-width: 500px;
            margin: 40px auto;
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 2px 10px #ccc;
        }
        h2 { text-align: center; color: #1769aa; }
        label { display: block; margin-top: 15px; }
        input, select {
            width: 100%;
            padding: 10px;
            margin-top: 7px;
            box-sizing: border-box;
        }
        button {
            width: 100%;
            padding: 12px;
            margin-top: 20px;
            background: #1769aa;
            color: white;
            border: none;
            cursor: pointer;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Bill Details</h2>

    <form action="${pageContext.request.contextPath}/bills/save" method="post">

        <input type="hidden" name="billId" value="${bill.billId}">

        <label>Select Appointment</label>
        <select name="appointment.appointmentId" required>
            <option value="">-- Select Appointment --</option>
            <c:forEach var="appointment" items="${appointments}">
                <option value="${appointment.appointmentId}">
                    Appointment #${appointment.appointmentId}
                    - ${appointment.patient.name}
                </option>
            </c:forEach>
        </select>

        <label>Bill Amount</label>
        <input type="number" name="amount"
               step="0.01" min="0"
               value="${bill.amount}" required>

        <label>Payment Status</label>
        <select name="paymentStatus" required>
            <option value="Pending">Pending</option>
            <option value="Paid">Paid</option>
            <option value="Unpaid">Unpaid</option>
        </select>

        <button type="submit">Save Bill</button>
    </form>

    <p>
        <a href="${pageContext.request.contextPath}/bills">Back to Bills</a>
    </p>
</div>

</body>
</html>
