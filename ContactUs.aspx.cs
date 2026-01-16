using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace EventManagementSystem
{
    public partial class Contact : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void BtnSend_Click(object sender, EventArgs e)
        {
            string connStr = ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "INSERT INTO ContactUs (Name, Email, Message) VALUES (@Name, @Email, @Message)";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@Name", txtName.Text);
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text);
                cmd.Parameters.AddWithValue("@Message", txtMessage.Text);

                conn.Open();
                cmd.ExecuteNonQuery();
                // You can also store or email the message if needed.
                lblMessage.Text = "Thank you for contacting us! We'll get back to you shortly.";
                txtName.Text = "";
                txtEmail.Text = "";
                txtMessage.Text = "";
            }
          
        }
    }
}