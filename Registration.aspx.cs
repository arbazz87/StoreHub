using System;
using System.Data.SqlClient;
using System.Configuration;

public partial class registration : System.Web.UI.Page
{
   
    protected void btnSignup_Click(object sender, EventArgs e)
    {
        if (Page.IsValid)
        {
            string Name = txtName.Text.Trim();
            string Email = txtEmail.Text.Trim();
            string Contact_No = txtContact.Text.Trim();
            string Password = txtPassword.Text.Trim();
            string Conf_Password = txtConfirmPassword.Text.Trim();

            string connString = ConfigurationManager.ConnectionStrings["StoreHubConnectionString"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "INSERT INTO StoreHub (Name, Email, Contact_No, Password,Conf_Password) VALUES (@Name, @Email, @Contact_No, @Password, @Conf_Password)";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Name", Name);
                    cmd.Parameters.AddWithValue("@Email", Email);
                    cmd.Parameters.AddWithValue("@Contact_No", Contact_No);
                    cmd.Parameters.AddWithValue("@Password", Password);
                    cmd.Parameters.AddWithValue("@Conf_Password", Conf_Password); // plain text

                    try
                    {
                        conn.Open();
                        cmd.ExecuteNonQuery();

                        // Start session
                        Session["UserEmail"] = Email;
                        Response.Redirect("Home.aspx");
                    }
                    catch (SqlException ex)
                    {
                        if (ex.Number == 2627)
                        {
                            lblMessage.Text = "Email is already registered.";
                        }
                        else
                        {
                            lblMessage.Text = "Database error: " + ex.Message;
                        }
                        lblMessage.ForeColor = System.Drawing.Color.Red;
                        lblMessage.Visible = true;
                    }
                    catch (Exception ex)
                    {
                        lblMessage.Text = "Error: " + ex.Message;
                        lblMessage.ForeColor = System.Drawing.Color.Red;
                        lblMessage.Visible = true;
                    }
                }
            }
        }
    }
    protected void txtEmail_TextChanged(object sender, EventArgs e)
    {

    }
    protected void Page_Load(object sender, EventArgs e)
    {

    }
}
