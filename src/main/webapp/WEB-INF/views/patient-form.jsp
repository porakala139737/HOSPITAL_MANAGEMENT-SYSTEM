
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Patient Registration</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #eaf2f8;
            padding: 30px;
        }

        .form-box {
            background: white;
            max-width: 450px;
            margin: auto;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 3px 12px rgba(0,0,0,0.1);
        }

        h2 {
            text-align: center;
            color: #167d9a;
        }

        label {
            display: block;
            margin-top: 12px;
        }

        input, select {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            box-sizing: border-box;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        button {
            width: 100%;
            padding: 12px;
            margin-top: 20px;
            background: #167d9a;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        .back {
            display: block;
            text-align: center;
            margin-top: 15px;
            color: #167d9a;
        }
    </style>
</head>
<body>

<div class="form-box">

    <h2>Patient Registration</h2>

    <form action="${pageContext.request.contextPath}/patients/save"
          method="post">

        <input type="hidden" name="patientId"
               value="${patient.patientId}">

        <label>Patient Name</label>
        <input type="text" name="name"
               value="${patient.name}" required>

        <label>Age</label>
        <input type="number" name="age"
               value="${patient.age}" min="0" required>

        <label>Gender</label>
        <select name="gender" required>
            <option value="">Select Gender</option>
            <option value="Male"
                ${patient.gender == 'Male' ? 'selected' : ''}>
                Male
            </option>
            <option value="Female"
                ${patient.gender == 'Female' ? 'selected' : ''}>
                Female
            </option>
            <option value="Other"
                ${patient.gender == 'Other' ? 'selected' : ''}>
                Other
            </option>
        </select>

        <label>Phone Number</label>
        <input type="tel" name="phone"
               value="${patient.phone}" required>

        <label>Address</label>
        <input type="text" name="address"
               value="${patient.address}" required>

        <button type="submit">Save Patient</button>

    </form>

    <a class="back"
       href="${pageContext.request.contextPath}/patients">
        Back to Patients
    </a>

</div>

</body>
</html>
