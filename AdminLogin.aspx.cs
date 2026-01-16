using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EventManagementSystem
{
	public partial class AdminLogin : System.Web.UI.Page
	{
        protected void BtnLogin_Click(object sender, EventArgs e)
        {
            string connStr = ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();
                string query = "SELECT COUNT(*) FROM Admin WHERE Username=@username AND Password=@password";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@username", txtUsername.Text);
                cmd.Parameters.AddWithValue("@password", txtPassword.Text);

                int count = (int)cmd.ExecuteScalar();
                if (count == 1)
                {
                    Session["Admin"] = txtUsername.Text;
                    Response.Redirect("Default.aspx"); // create this page next
                }
                else
                {
                    lblMessage.Text = "Invalid credentials!";
                }
            }
        }
    }
}