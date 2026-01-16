using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EventManagementSystem
{
	public partial class Register : System.Web.UI.Page
	{
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadEvents();
            }
        }

        private void LoadEvents()
        {
            string connStr = ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "SELECT Id, Name FROM Events";
                SqlDataAdapter da = new SqlDataAdapter(query, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                ddlEvents.DataSource = dt;
                ddlEvents.DataTextField = "Name";
                ddlEvents.DataValueField = "Id";
                ddlEvents.DataBind();
            }
        }

        protected void BtnRegister_Click(object sender, EventArgs e)
        {
            string connStr = ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string selectQuery = "SELECT Email, EventId FROM Register";
                SqlDataAdapter da = new SqlDataAdapter(selectQuery, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);

                var isExist = dt.AsEnumerable().Where(row => row.Field<string>("Email") == txtEmail.Text.ToLower()
                && row.Field<int>("EventId") == Convert.ToInt32(ddlEvents.SelectedValue))
                    .Count() > 0;

                if(isExist)
                {
                    lblStatus.Text = "User is already registered for this event!";
                    return;
                }

                string query = "INSERT INTO Register (Name, Email, EventId) VALUES (@Name, @Email, @EventId)";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@Name", txtName.Text);
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text.ToLower());
                cmd.Parameters.AddWithValue("@EventId", ddlEvents.SelectedValue);

                conn.Open();
                cmd.ExecuteNonQuery();
                lblStatus.Text = "You have successfully registered!";
                txtName.Text = "";
                txtEmail.Text = "";
            }
        }
    }
}