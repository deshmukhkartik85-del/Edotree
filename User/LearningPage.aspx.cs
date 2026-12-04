using System;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class User_LearningPage : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        // Logic for page load
    }

    protected void videoRepeater_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            // Get the video URL from the data source (assuming it's called "cvidadress")
            var videoUrl = DataBinder.Eval(e.Item.DataItem, "cvidadress") as string;

            // Find the Literal control in the current repeater item
            var videoEmbed = e.Item.FindControl("videoEmbed") as Literal;

            if (videoEmbed != null) // Ensure the videoEmbed control is found
            {
                // Check if the video URL exists and decide which HTML to render
                if (!string.IsNullOrEmpty(videoUrl))
                {
                    if (videoUrl.Contains("http"))
                    {
                        // Directly embed the YouTube URL in the iframe without extracting the video ID
                        videoEmbed.Text = "<iframe width='560' height='315' src='" + videoUrl + "' frameborder='0' allowfullscreen></iframe>";
                    }
                    else if (videoUrl.EndsWith(".mp4"))
                    {
                        // Assuming the video is stored in the "UploadedVideos" folder under the root of the project
                        string videoFilePath = ResolveUrl("../Instructor/dashboard/UploadedPerVideo/" + videoUrl);
                        videoEmbed.Text = "<video width='560' height='315' controls><source src='" + videoFilePath + "' type='video/mp4'>Your browser does not support the video tag.</video>";
                    }
                    else
                    {
                        // Optionally handle unsupported video URL types here
                        videoEmbed.Text = "Invalid video URL.";
                    }
                }
                else
                {
                    // If videoUrl is empty or null, you can handle it
                    videoEmbed.Text = "Video URL is missing.";
                }
            }

            // Set the CommandArgument for the Watch button with the video URL
            var btnWatch = e.Item.FindControl("btnWatch") as Button;
            if (btnWatch != null)
            {
                btnWatch.CommandArgument = videoUrl;
            }
        }
    }

    protected void btnWatch_Click(object sender, EventArgs e)
    {
        Button btnWatch = (Button)sender;
        string videoUrl = btnWatch.CommandArgument;

        // Trigger JavaScript function to show the video
        if (!string.IsNullOrEmpty(videoUrl))
        {
            string script = "showVideo('" + videoUrl + "');";
            ScriptManager.RegisterStartupScript(this, this.GetType(), "ShowVideo", script, true);
        }
        else
        {
            // Optionally handle cases where the video URL is null or empty
            ScriptManager.RegisterStartupScript(this, this.GetType(), "ErrorVideo", "alert('Video URL is missing or invalid.');", true);
        }
    }
}
