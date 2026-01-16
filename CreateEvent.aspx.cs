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
	public partial class CreateEvent : System.Web.UI.Page
	{
        protected void BtnAdd_Click(object sender, EventArgs e)
        {
            string connStr = ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "INSERT INTO Events (Name, Date, Location) VALUES (@Name, @Date, @Location)";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@Name", txtName.Text);
                cmd.Parameters.AddWithValue("@Date", txtDate.Text);
                cmd.Parameters.AddWithValue("@Location", txtLocation.Text);

                conn.Open();
                cmd.ExecuteNonQuery();
                lblMessage.Text = "Event created successfully!";
                txtName.Text = "";
                txtDate.Text = "";
                txtLocation.Text = "";
            }
        }
    }
}