using System;
using System.Configuration;
using System.Data.SqlClient;
namespace HMS
{
    public partial class Dashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["PatientID"] == null) { Response.Redirect("Login.aspx"); }
            if (!IsPostBack)
            {
                lblPatientName.Text = Session["PatientName"].ToString();
                LoadNextAppointment();
            }
        }
        private void LoadNextAppointment()
        {
            string cs = ConfigurationManager.ConnectionStrings["MyConnectionString"].ConnectionString;
            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();
                string q = "SELECT TOP 1 D.FullName, A.AppointmentDate FROM Appointments A JOIN Doctors D ON A.DoctorID = D.DoctorID WHERE A.PatientID = @PatientID AND A.AppointmentDate >= GETDATE() ORDER BY A.AppointmentDate ASC";
                using (SqlCommand cmd = new SqlCommand(q, con))
                {
                    cmd.Parameters.AddWithValue("@PatientID", Convert.ToInt32(Session["PatientID"]));
                    SqlDataReader reader = cmd.ExecuteReader();
                    if (reader.Read())
                    {
                        lblNextAppointment.Text = "With <strong>Dr. " + reader["FullName"] + "</strong> on <strong>" + Convert.ToDateTime(reader["AppointmentDate"]).ToString("dddd, MMM dd yyyy 'at' h:mm tt") + "</strong>.";
                    }
                }
            }
        }
    }
}