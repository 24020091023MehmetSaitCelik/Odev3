using System;
using System.Data;
using System.Data.SqlClient;

namespace HospitalWebForms
{
    public partial class Doctors : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int clinicId = Convert.ToInt32(Request.QueryString["clinicId"] ?? "0");
                BindDoctors(clinicId);
            }
        }

        private void BindDoctors(int clinicId)
        {
            using (SqlConnection conn = DBHelper.GetConnection())
            {
                string query = "SELECT * FROM Doctors WHERE ClinicID = @clinicId";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@clinicId", clinicId);
                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);
                        rptDoctors.DataSource = dt;
                        rptDoctors.DataBind();
                    }
                }
            }
        }
    }
}