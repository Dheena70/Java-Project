package myStudent;
import java.io.*;

@SuppressWarnings("serial")
public class Student implements Serializable {
	
	String firstname;
	String lastname;
	String department;
	String phonenumber;
	String dateofbirth;

	public Student() {
		
		firstname=null;
		lastname=null;
		department=null;
		phonenumber=null;
		dateofbirth=null;
	}
		
		public void setfirstname(String firstname) {
			this.firstname=firstname;
		}
		public String getfirstname() {
			return firstname;	
		}
		
		public void setlastname(String lastname) {
			this.lastname=lastname;
		}
		public String getlastname() {
			return lastname;
		}
		
		public void setdepartment(String department) {
			this.department=department;
		}
		public String getdepartment() {
			return department;
		}
		
		public void setphonenumber(String phonenumber) {
			this.phonenumber=phonenumber;
		}
		public String getphonenumber() {
			return phonenumber;
		}
		
		public void setdateofbirth(String dateofbirth) {
			this.dateofbirth=dateofbirth;
		}
		public String getdateofbirth() {
			return dateofbirth;
		}
}
