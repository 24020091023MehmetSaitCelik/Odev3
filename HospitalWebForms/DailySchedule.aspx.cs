using System;
using System.Data;
using System.Data.SqlClient;

namespace HospitalWebForms
{
    public partial class DailySchedule : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int docId = Convert.ToInt32(Request.QueryString["docId"] ?? "0");
                BindSchedule(docId);
            }
        }

        private void BindSchedule(int docId)
        {
            using (SqlConnection conn = DBHelper.GetConnection())
            {
                string query = @"SELECT a.AppointmentDate, p.FullName as PatientName, p.ID as PatientID, a.Complaint 
                                 FROM Appointments a 
                                 JOIN Patients p ON a.PatientID = p.ID 
                                 WHERE a.DoctorID = @dId AND CAST(a.AppointmentDate AS DATE) = CAST(GETDATE() AS DATE)
                                 ORDER BY a.AppointmentDate ASC";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@dId", docId);
                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);
                        gvSchedule.DataSource = dt;
                        gvSchedule.DataBind();
                    }
                }
            }
        }
    }
}