
using System;
using System.Configuration;
using System.Data.SqlClient;

namespace ProjectFolder_AP
{
    public partial class Signup : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSignup_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            string name = txtName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string country = ddlCountry.SelectedValue;
            string password = txtPassword.Text;

            string connectionString =
                ConfigurationManager.ConnectionStrings["SaffronDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "INSERT INTO Users (FullName, Email, Country, Password) " +
                               "VALUES (@Name, @Email, @Country, @Password)";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@Name", name);
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.Parameters.AddWithValue("@Country", country);
                    cmd.Parameters.AddWithValue("@Password", password);

                    try
                    {
                        con.Open();

                        int result = cmd.ExecuteNonQuery();

                        if (result > 0)
                        {
                            Response.Redirect("~/Login.aspx?registered=1", false);
                            Context.ApplicationInstance.CompleteRequest();
                        }
                    }
                    catch (SqlException ex)
                    {
                        if (ex.Number == 2627 || ex.Number == 2601)
                        {
                            lblMessage.ForeColor =
                                System.Drawing.Color.Red;

                            lblMessage.Text =
                                "This email is already registered. Please use another email.";
                        }
                        else
                        {
                            lblMessage.ForeColor =
                                System.Drawing.Color.Red;

                            lblMessage.Text =
                                "Unable to create account. Please try again.";
                        }
                    }
                }
            }
        }
    }
}
