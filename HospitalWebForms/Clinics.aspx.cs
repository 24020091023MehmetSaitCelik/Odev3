using System;
using System.Data;
using System.Data.SqlClient;

namespace HospitalWebForms
{
    public partial class Clinics : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindClinics();
            }
        }

        private void BindClinics()
        {
            using (SqlConnection conn = DBHelper.GetConnection())
            {
                string query = "SELECT * FROM Clinics";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);
                        gvClinics.DataSource = dt;
                        gvClinics.DataBind();
                    }
                }
            }
        }
    }
}