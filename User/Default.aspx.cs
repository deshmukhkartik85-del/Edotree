using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration; 

public partial class User_Default : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["LIS"]);
        con.Open();
        SqlCommand cmd = new SqlCommand();
        cmd.Connection = con;

        cmd.CommandText = "Select name ,email, mobile From Registration Where email=@email";

        cmd.Parameters.AddWithValue("@email", Session["email"].ToString());

        cmd.Connection = con;
        SqlDataReader dr = cmd.ExecuteReader();
        if (dr.Read())
        {
            txtname.Text = dr.GetString(0);
            txtemail.Text = dr.GetString(1);
            txtph.Text = dr.GetString(2);
   
        }

        con.Close();

    }
}