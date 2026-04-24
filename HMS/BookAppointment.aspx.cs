using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;
namespace HMS
{
    public partial class BookAppointment : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["PatientID"] == null) { Response.Redirect("Login.aspx"); }
            if (!IsPostBack) { LoadDoctors(); }
        }
        private void LoadDoctors()
        {
            string cs = ConfigurationManager.ConnectionStrings["MyConnectionString"].ConnectionString;
            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();
                string q = "SELECT DoctorID, FullName + ' (' + Specialization + ')' AS DoctorInfo FROM Doctors ORDER BY FullName";
                using (SqlDataAdapter sda = new SqlDataAdapter(q, con))
                {
                    DataTable dt = new DataTable();
                    sda.Fill(dt);
                    ddlDoctors.DataSource = dt;
                    ddlDoctors.DataTextField = "DoctorInfo";
                    ddlDoctors.DataValueField = "DoctorID";
                    ddlDoctors.DataBind();
                    ddlDoctors.Items.Insert(0, new ListItem("-- Select a Doctor --", "0"));
                }
            }
        }
        protected void btnBook_Click(object sender, EventArgs e)
        {
            DateTime appDate;
            if (ddlDoctors.SelectedIndex == 0 || !DateTime.TryParse(txtAppDate.Text, out appDate))
            {
                lblMessage.Text = "Please select a doctor and enter a valid date.";
                return;
            }
            string cs = ConfigurationManager.ConnectionStrings["MyConnectionString"].ConnectionString;
            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();
                string q = "INSERT INTO Appointments (PatientID, DoctorID, AppointmentDate, Reason) VALUES (@PatientID, @DoctorID, @AppointmentDate, @Reason)";
                using (SqlCommand cmd = new SqlCommand(q, con))
                {
                    cmd.Parameters.AddWithValue("@PatientID", Convert.ToInt32(Session["PatientID"]));
                    cmd.Parameters.AddWithValue("@DoctorID", Convert.ToInt32(ddlDoctors.SelectedValue));
                    cmd.Parameters.AddWithValue("@AppointmentDate", appDate);
                    cmd.Parameters.AddWithValue("@Reason", txtReason.Text.Trim());
                    cmd.ExecuteNonQuery();
                }
            }
            lblMessage.Text = "Appointment booked successfully!";
            lblMessage.ForeColor = System.Drawing.Color.Green;
        }
    }
}