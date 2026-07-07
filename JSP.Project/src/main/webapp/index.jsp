<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Details</title>
<style>
*{
 margin: 0;
 padding: 0;
 box-sizing: border-box;
 font-family: Arial, sans-serif;
}

body {
    display: flex;
    flex-direction: column;
    align-items: center;      /* Horizontal center */
    padding: 20px;
    background-color: #fafafa;
    width: 100%;
}

/* Force all panel forms to stretch fully across the card space layouts */
table.form-table {
    width: 100%;
    border-collapse: collapse;
    margin: 20px 0;
}

table.form-table td {
    padding: 10px;
}

table.form-table td:first-child {
    width: 180px;
    font-weight: bold;
}

/* Make form elements utilize 100% room width of their table cells */
input[type="text"], 
input[type="date"], 
select {
    width: 100%;
    padding: 8px 10px;
    border: 1px solid #ccc;
    border-radius: 4px;
    font-size: 14px;
    background-color: #fff;
}

input:disabled, select:disabled {
    background-color: #e9ecef !important;
    color: #6c757d;
    cursor: not-allowed;
}

h1 {
    text-align: center;
    margin-top: 20px;
    font-size: 24px;
    color: #333;
}

/* Unified dashboard layout box parameters width expanded to 95% for full screen */
.card-container {
    width: 100%;
    max-width: 900px;
    border: 1px solid #ccc;
    background: #fff;
    padding: 25px;
    margin-top: 20px;
    border-radius: 5px;
    box-shadow: 0 2px 5px rgba(0,0,0,0.05);
}

input[type="submit"], .btn-cancel {
    padding: 8px 25px; 
    cursor: pointer;
    font-weight: bold;
    border-radius: 4px;
    border: 1px solid #555;
    font-size: 14px;
    text-decoration: none;
    display: inline-block;
    text-align: center;
}

.btn-cancel {
    background-color: #e0e0e0;
    color: black;
    margin-right: 10px;
}
.btn-cancel:hover {
    background-color: #d4d4d4;
}
</style>
</head>
<body>

<sql:setDataSource
  var="myDatabase"
  driver="com.mysql.cj.jdbc.Driver"
  url="jdbc:mysql://localhost:3306/studentjsp"
  user="root"
  password="Thilsh70$"/>

<sql:query var="idList" dataSource="${myDatabase}">
    SELECT id FROM student ORDER BY id ASC;
</sql:query>


<div class="card-container" style="border-top: 4px solid green;">
    <h1>Please Insert the Student Details:</h1>
    <form action="Process.jsp" method="GET">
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
    
    <form action="index.jsp" method="GET">
        <table class="form-table">
            <tr>
                <td style="width: 180px;"><label>Select Student ID:</label></td>
                <td>
                    <select name="idinput" style="width: 70%; display: inline-block;">
                        <option value=""></option>
                        <c:forEach var="idRow" items="${idList.rows}">
                            <option value="${idRow.id}" ${param.idinput == idRow.id ? 'selected' : ''}>${idRow.id}</option>
                        </c:forEach>
                    </select>
                    <input type="submit" value="Search" style="background-color: purple; color: white; width: 25%; display: inline-block; margin-left: 3%;">
                </td>
            </tr>
        </table>
    </form>

    <c:if test="${not empty param.idinput}">
        <sql:query var="currentStudent" dataSource="${myDatabase}">
            SELECT * FROM student WHERE id = ?;
            <sql:param value="${param.idinput}"></sql:param>
        </sql:query>
        
        <form action="Updateprocess.jsp" method="GET" onsubmit="return validateUpdateForm();">
            <input type="hidden" name="student_id" value="${param.idinput}">
            <table border="1" style="border-collapse: collapse; width:100%; border-color:#ddd; margin: 20px 0;">
                <c:forEach var="row" items="${currentStudent.rows}">
                    <tr>
                        <td style="width: 50px; text-align: center; padding: 10px;"><input type="checkbox" name="myfield" value="first_name" id="chk_fn" onchange="toggleField('chk_fn', 'in_fn')" style="width: 18px; height: 18px; cursor: pointer;"></td>
                        <td style="width: 150px; padding: 10px;"><label for="chk_fn">First Name:</label></td>
                        <td style="padding: 10px;"><input type="text" name="first_nameInput" id="in_fn" value="${row.first_name}" disabled></td>
                    </tr>
                    <tr>
                        <td style="text-align: center; padding: 10px;"><input type="checkbox" name="myfield" value="last_name" id="chk_ln" onchange="toggleField('chk_ln', 'in_ln')" style="width: 18px; height: 18px; cursor: pointer;"></td>
                        <td style="padding: 10px;"><label for="chk_ln">Last Name:</label></td>
                        <td style="padding: 10px;"><input type="text" name="last_nameInput" id="in_ln" value="${row.last_name}" disabled></td>
                    </tr>
                    <tr>
                        <td style="text-align: center; padding: 10px;"><input type="checkbox" name="myfield" value="department" id="chk_dp" onchange="toggleField('chk_dp', 'in_dp')" style="width: 18px; height: 18px; cursor: pointer;"></td>
                        <td style="padding: 10px;"><label for="chk_dp">Department:</label></td>
                        <td style="padding: 10px;">
                            <select name="departmentInput" id="in_dp" disabled>
                                <option value="${row.department}">${row.department} (Current)</option>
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
                        <td style="text-align: center; padding: 10px;"><input type="checkbox" name="myfield" value="phone_number" id="chk_ph" onchange="toggleField('chk_ph', 'in_ph')" style="width: 18px; height: 18px; cursor: pointer;"></td>
                        <td style="padding: 10px;"><label for="chk_ph">Phone Number:</label></td>
                        <td style="padding: 10px;"><input type="text" name="phone_numberInput" id="in_ph" value="${row.phone_number}" disabled></td>
                    </tr>
                    <tr>
                        <td style="text-align: center; padding: 10px;"><input type="checkbox" name="myfield" value="date_of_birth" id="chk_db" onchange="toggleField('chk_db', 'in_db')" style="width: 18px; height: 18px; cursor: pointer;"></td>
                        <td style="padding: 10px;"><label for="chk_db">Date of Birth:</label></td>
                        <td style="padding: 10px;"><input type="date" name="date_of_birthInput" id="in_db" value="${row.date_of_birth}" disabled></td>
                    </tr>
                    <tr>
                        <td colspan="3" align="right" style="padding: 15px;">
                            <input type="submit" value="Update Checked Fields" style="background-color: orange;">
                        </td>
                    </tr>
                </c:forEach>
            </table>
        </form>
    </c:if>
</div>


<div class="card-container" style="border-top: 4px solid red;">
    <h1>Delete Student Record:</h1>
    <form action="ConfirmDelete.jsp" method="GET">
        <table class="form-table">
            <tr>
                <td><label>Select Student ID to Delete:</label></td>
                <td>
                    <select name="student_id" required>
                        <option value=""></option>
                        <c:forEach var="idRow" items="${idList.rows}">
                            <option value="${idRow.id}">${idRow.id}</option>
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
    <h1>Please click the button for select the Student Details</h1>
    <form action="select.jsp" method="GET">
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