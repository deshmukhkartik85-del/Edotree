using System;
using System.Activities.Statements;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Net.Mime;

public partial class User_Already_Purchased : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        SqlConnection mycon = new SqlConnection(@"Data Source=LAPTOP-2NSNCGVK\SQLEXPRESS; Integrated Security=True; Persist Security Info=False; Pooling=False; MultipleActiveResultSets=False; Encrypt=True; TrustServerCertificate=True; Application Name=""Microsoft SQL Server Data Tools, SQL Server Object Explorer""; Command Timeout=0");
        // string name = Session["name"].ToString();
    }
}