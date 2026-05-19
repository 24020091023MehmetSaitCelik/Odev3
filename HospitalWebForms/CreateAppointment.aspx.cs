using System;
using System.Data.SqlClient;

namespace HospitalWebForms
{
    public partial class CreateAppointment : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // İlk açılışta yapılacak işlemler gerekirse buraya yazılır.
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            int docId = Convert.ToInt32(Request.QueryString["docId"] ?? "0");
            int patientId = 0;

            using (SqlConnection conn = DBHelper.GetConnection())
            {
                conn.Open();

                // 1. Hasta kontrol et veya kaydet
                string checkQuery = "SELECT ID FROM Patients WHERE TCIdentity = @tc";
                using (SqlCommand cmd = new SqlCommand(checkQuery, conn))
                {
                    cmd.Parameters.AddWithValue("@tc", txtTC.Text);
                    var result = cmd.ExecuteScalar();

                    if (result != null)
                    {
                        patientId = (int)result;
                    }
                    else
                    {
                        string insertPatient = "INSERT INTO Patients (TCIdentity, FullName, Phone, BloodType) OUTPUT INSERTED.ID VALUES (@tc, @name, @phone, @blood)";
                        using (SqlCommand insCmd = new SqlCommand(insertPatient, conn))
                        {
                            insCmd.Parameters.AddWithValue("@tc", txtTC.Text);
                            insCmd.Parameters.AddWithValue("@name", txtName.Text);
                            insCmd.Parameters.AddWithValue("@phone", string.IsNullOrEmpty(txtPhone.Text) ? (object)DBNull.Value : txtPhone.Text);
                            insCmd.Parameters.AddWithValue("@blood", string.IsNullOrEmpty(txtBlood.Text) ? (object)DBNull.Value : txtBlood.Text);
                            patientId = (int)insCmd.ExecuteScalar();
                        }
                    }
                }

                // 2. Randevuyu ekle
                string insertApp = "INSERT INTO Appointments (PatientID, DoctorID, AppointmentDate, Complaint) VALUES (@pId, @dId, @date, @comp)";
                using (SqlCommand appCmd = new SqlCommand(insertApp, conn))
                {
                    appCmd.Parameters.AddWithValue("@pId", patientId);
                    appCmd.Parameters.AddWithValue("@dId", docId);
                    appCmd.Parameters.AddWithValue("@date", Convert.ToDateTime(txtDate.Text));
                    appCmd.Parameters.AddWithValue("@comp", string.IsNullOrEmpty(txtComplaint.Text) ? (object)DBNull.Value : txtComplaint.Text);
                    appCmd.ExecuteNonQuery();
                }
            }

            // İşlem bitince ana sayfaya gönder
            Response.Redirect("Clinics.aspx");
        }
    }
}