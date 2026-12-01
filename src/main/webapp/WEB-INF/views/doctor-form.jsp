
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Doctor Registration</title>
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

        input {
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

    <h2>Doctor Registration</h2>

    <form action="${pageContext.request.contextPath}/doctors/save"
          method="post">

        <input type="hidden" name="doctorId"
               value="${doctor.doctorId}">

        <label>Doctor Name</label>
        <input type="text" name="name"
               value="${doctor.name}" required>

        <label>Specialization</label>
        <input type="text" name="specialization"
               value="${doctor.specialization}" required>

        <label>Phone Number</label>
        <input type="tel" name="phone"
               value="${doctor.phone}" required>

        <label>Email Address</label>
        <input type="email" name="email"
               value="${doctor.email}" required>

        <button type="submit">Save Doctor</button>

    </form>

    <a class="back"
       href="${pageContext.request.contextPath}/doctors">
        Back to Doctors
    </a>

</div>

</body>
</html>
