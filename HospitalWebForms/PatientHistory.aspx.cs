using System;
using System.Data;
using System.Data.SqlClient;

namespace HospitalWebForms
{
    public partial class PatientHistory : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int patientId = Convert.ToInt32(Request.QueryString["patientId"] ?? "0");
                LoadPatientCard(patientId);
                LoadMedicalHistory(patientId);
            }
        }

        private void LoadPatientCard(int patientId)
        {
            using (SqlConnection conn = DBHelper.GetConnection())
            {
                string query = "SELECT * FROM Patients WHERE ID = @pId";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@pId", patientId);
                    conn.Open();
                    using (SqlDataReader dr = cmd.ExecuteReader())
                    {
                        if (dr.Read())
                        {
                            litPatientName.Text = dr["FullName"].ToString();
                            litTC.Text = dr["TCIdentity"].ToString();
                            litBlood.Text = dr["BloodType"].ToString();
                        }
                    }
                }
            }
        }

        private void LoadMedicalHistory(int patientId)
        {
            using (SqlConnection conn = DBHelper.GetConnection())
            {
                string query = @"SELECT a.AppointmentDate, a.Complaint, d.FullName as DoctorName, pr.MedicationList 
                                 FROM Appointments a 
                                 JOIN Doctors d ON a.DoctorID = d.ID 
                                 LEFT JOIN Prescriptions pr ON pr.AppointmentID = a.ID 
                                 WHERE a.PatientID = @pId ORDER BY a.AppointmentDate DESC";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@pId", patientId);
                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);
                        rptHistory.DataSource = dt;
                        rptHistory.DataBind();
                    }
                }
            }
        }
    }
}