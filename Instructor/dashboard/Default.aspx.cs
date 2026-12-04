using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
using System.Data.Common;
using System.Text.RegularExpressions;

public partial class Instructor_dashboard_Default : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        lblInstructorName.Text = Session["INSTRUfname"].ToString();
        lblInstructorEmail.Text = Session["INSTRUemail"].ToString();
        int idd = Convert.ToInt32(Session["INSTRUid"]);
        SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["LIS"]);
        con.Open();

        SqlCommand cmd = new SqlCommand {CommandText = "select  c.idInstructor sum(finalamount) as famt , count(p.cid) as cnt  from CourseData c inner join purchase_course p on c.cid = p.cid where c.idInstructor = @id0"};
        

       cmd.Parameters.AddWithValue("@id", idd);

       cmd.Connection = con;
       SqlDataReader dr = cmd.ExecuteReader();
       if (dr.Read())
       {
            //lblTotalIncome.Text = dr.GetInt32(0).ToString();
            lblTotalIncome.Text = dr.IsDBNull(0) ? "0" : dr.GetInt32(0).ToString();
            lblTotalStudents.Text = dr.GetInt32(1).ToString(); 
      
       }

       con.Close(); 


    }

}