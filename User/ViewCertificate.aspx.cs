using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class User_Certificate : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

        lblName.Text = Session["name"].ToString();

        // Display the current date with numeric month (e.g., "MM/dd/yyyy")
        lblDate.Text =   DateTime.Now.ToString("MM/dd/yyyy"); // Numeric month and day

        // Retrieve the name from querystring and display it inside the certificate
        lblCourse.Text =  Request.QueryString["cname"].ToString();
    }
}