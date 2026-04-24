using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
namespace HMS
{
    public partial class MyAppointments : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["PatientID"] == null) { Response.Redirect("Login.aspx"); }
            if (!IsPostBack)
            {
                BindAppointmentsGrid();
                BindRecordsGrid();
            }
        }
        private void BindAppointmentsGrid()
        {
            string cs = ConfigurationManager.ConnectionStrings["MyConnectionString"].ConnectionString;
            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();
                string q = "SELECT A.AppointmentDate, D.FullName AS DoctorName, D.Specialization, A.Reason FROM Appointments A JOIN Doctors D ON A.DoctorID = D.DoctorID WHERE A.PatientID = @PatientID ORDER BY A.AppointmentDate DESC";
                using (SqlDataAdapter sda = new SqlDataAdapter(q, con))
                {
                    sda.SelectCommand.Parameters.AddWithValue("@PatientID", Convert.ToInt32(Session["PatientID"]));
                    DataTable dt = new DataTable();
                    sda.Fill(dt);
                    gvAppointments.DataSource = dt;
                    gvAppointments.DataBind();
                }
            }
        }
        private void BindRecordsGrid()
        {
            string cs = ConfigurationManager.ConnectionStrings["MyConnectionString"].ConnectionString;
            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();
                string q = "SELECT MR.RecordDate, D.FullName AS DoctorName, MR.Diagnosis, MR.Prescription FROM MedicalRecords MR JOIN Appointments A ON MR.AppointmentID = A.AppointmentID JOIN Doctors D ON A.DoctorID = D.DoctorID WHERE A.PatientID = @PatientID ORDER BY MR.RecordDate DESC";
                using (SqlDataAdapter sda = new SqlDataAdapter(q, con))
                {
                    sda.SelectCommand.Parameters.AddWithValue("@PatientID", Convert.ToInt32(Session["PatientID"]));
                    DataTable dt = new DataTable();
                    sda.Fill(dt);
                    gvRecords.DataSource = dt;
                    gvRecords.DataBind();
                }
            }
        }
    }
}