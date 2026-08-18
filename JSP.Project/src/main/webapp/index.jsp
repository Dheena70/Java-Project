<?xml version="1.0" encoding="UTF-8"?>
<!-- Updated index.jsp to use servlet-driven model. This file replaces direct SQL tags with server-provided attributes. -->
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Details</title>
<style>
/* existing styles kept for brevity */
*{ margin: 0; padding: 0; box-sizing: border-box; font-family: Arial, sans-serif; }
body { display: flex; flex-direction: column; align-items: center; padding: 20px; background-color: #fafafa; width: 100%; }
.card-container { width: 100%; max-width: 900px; border: 1px solid #ccc; background: #fff; padding: 25px; margin-top: 20px; border-radius: 5px; box-shadow: 0 2px 5px rgba(0,0,0,0.05); }
input[type="submit"], .btn-cancel { padding: 8px 25px; cursor: pointer; font-weight: bold; border-radius: 4px; border: 1px solid #555; font-size: 14px; text-decoration: none; display: inline-block; }
</style>
</head>
<body>

<c:if test="${not empty errors}">
    <div style="color: red; margin-bottom: 16px; white-space: pre-wrap;">${errors}</div>
</c:if>
<c:if test="${not empty message}">
    <div style="color: green; margin-bottom: 16px;">${message}</div>
</c:if>

<div class="card-container" style="border-top: 4px solid green;">
    <h1>Please Insert the Student Details:</h1>
    <form action="insert" method="post">
    <table class="form-table">
    <tr><td><label>First Name:</label></td>
    <td><input type="text" name="fName" placeholder="FirstName" required ></td></tr>
    <tr><td><label>Last Name:</label></td>
    <td><input type="text" name="lName" placeholder="LastName" required></td></tr>
    <tr><td>
    <label>Department:</label></td>
    <td><select name="dept" required>
    <option value=""></option>
    <option>Aeronautical engineering</option>
    <option>BioTech</option>
    <option>Civil Engineering</option>
    <option>Computer Science</option>
    <option>Computer Application</option>
    <option>Computer Engineering</option>
    <option>Electrical Communication Engineering</option>
    <option>Electrical and Electronics Engineering</option>
    <option>Mechanical Engineering</option>
    <option>Petrochemical Engineering</option>
    </select></td></tr>
    <tr><td><label>Phone Number:</label></td>
    <td><input type="text" name="phone" placeholder="PhoneNumber" required></td></tr>
    <tr><td><label>Date of Birth:</label></td>
    <td><input type="Date" name="dDate" required></td></tr>
    <tr><td colspan="2" align="right">
    <input type="submit" value="Insert Student Details" style="background-color: lightgreen;"></td></tr>
    </table>
    </form>
</div>

<div class="card-container" style="border-top: 4px solid orange;">
    <h1>Update Student Details:</h1>
    <form action="update" method="post" onsubmit="return validateUpdateForm();">
        <table class="form-table" style="width:100%;">
            <tr>
                <td style="width: 180px;"><label>Select Student ID:</label></td>
                <td>
                    <select name="student_id" style="width: 70%; display: inline-block;">
                        <option value=""></option>
                        <c:forEach var="id" items="${idList}">
                            <option value="${id}">${id}</option>
                        </c:forEach>
                    </select>
                    <input type="submit" value="Update Checked Fields" style="background-color: orange; color: white; width: 25%; display: inline-block; margin-left: 3%;">
                </td>
            </tr>
            <tr>
                <td colspan="2">
                    <!-- Users can optionally include fields to update by naming the checkbox values to match DB columns -->
                    <table style="width:100%; margin-top:10px;">
                        <tr>
                            <td><input type="checkbox" name="myfield" value="first_name" id="chk_fn" onchange="toggleField('chk_fn','in_fn')"></td>
                            <td><label for="chk_fn">First Name:</label></td>
                            <td><input type="text" name="first_nameInput" id="in_fn" disabled></td>
                        </tr>
                        <tr>
                            <td><input type="checkbox" name="myfield" value="last_name" id="chk_ln" onchange="toggleField('chk_ln','in_ln')"></td>
                            <td><label for="chk_ln">Last Name:</label></td>
                            <td><input type="text" name="last_nameInput" id="in_ln" disabled></td>
                        </tr>
                        <tr>
                            <td><input type="checkbox" name="myfield" value="department" id="chk_dp" onchange="toggleField('chk_dp','in_dp')"></td>
                            <td><label for="chk_dp">Department:</label></td>
                            <td>
                                <select name="departmentInput" id="in_dp" disabled>
                                    <option value="">(choose)</option>
                                    <option>Aeronautical engineering</option>
                                    <option>BioTech</option>
                                    <option>Civil Engineering</option>
                                    <option>Computer Science</option>
                                    <option>Computer Application</option>
                                    <option>Computer Engineering</option>
                                    <option>Electrical Communication Engineering</option>
                                    <option>Electrical and Electronics Engineering</option>
                                    <option>Mechanical Engineering</option>
                                    <option>Petrochemical Engineering</option>
                                </select>
                            </td>
                        </tr>
                        <tr>
                            <td><input type="checkbox" name="myfield" value="phone_number" id="chk_ph" onchange="toggleField('chk_ph','in_ph')"></td>
                            <td><label for="chk_ph">Phone Number:</label></td>
                            <td><input type="text" name="phone_numberInput" id="in_ph" disabled></td>
                        </tr>
                        <tr>
                            <td><input type="checkbox" name="myfield" value="date_of_birth" id="chk_db" onchange="toggleField('chk_db','in_db')"></td>
                            <td><label for="chk_db">Date of Birth:</label></td>
                            <td><input type="date" name="date_of_birthInput" id="in_db" disabled></td>
                        </tr>
                    </table>
                </td>
            </tr>
        </table>
    </form>
</div>

<div class="card-container" style="border-top: 4px solid red;">
    <h1>Delete Student Record:</h1>
    <form action="delete" method="post">
        <table class="form-table">
            <tr>
                <td><label>Select Student ID to Delete:</label></td>
                <td>
                    <select name="student_id" required>
                        <option value=""></option>
                        <c:forEach var="id" items="${idList}">
                            <option value="${id}">${id}</option>
                        </c:forEach>
                    </select>
                </td>
            </tr>
            <tr>
                <td colspan="2" align="right">
                    <input type="submit" value="Select Profile" style="background-color: purple; color: white;">
                </td>
            </tr>
        </table>
    </form>
</div>

<div class="card-container" style="border-top: 4px solid blue;">
    <h1>Please click the button to view Student Details</h1>
    <form action="select" method="get">
       <table style="margin: 10px 0 0 0;">
       <tr><td align="center">
       <input type="submit" value="View Students Details" style="background-color: lightblue; padding: 10px 30px;"></td></tr>
       </table>
    </form>
</div>

<script>
function toggleField(checkboxId, inputId) {
    var checkbox = document.getElementById(checkboxId);
    var inputField = document.getElementById(inputId);
    if(checkbox.checked) {
        inputField.disabled = false;
        inputField.focus();
        inputField.setAttribute("required", "required");
    } else {
        inputField.disabled = true;
        inputField.removeAttribute("required");
    }
}

function validateUpdateForm() {
    var checkboxes = document.querySelectorAll('input[name="myfield"]');
    var anyChecked = false;
    for(var i = 0; i < checkboxes.length; i++) {
        if(checkboxes[i].checked) { anyChecked = true; break; }
    }
    if(!anyChecked) {
        alert("Please check at least one checkbox field to modify!");
        return false;
    }
    return true;
}
</script>

</body>
</html>
