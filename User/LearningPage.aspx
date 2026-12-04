<%@ Page Title="" Language="C#" MasterPageFile="~/User/UserMasterPage.master" AutoEventWireup="true" CodeFile="LearningPage.aspx.cs" Inherits="User_LearningPage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f9;
        }

        .video-list-container {
            padding: 20px;
            max-width: 1200px;
            margin: 0 auto;
        }

        /* Title */
        h2 {
            text-align: center;
            margin-bottom: 20px;
        }

        /* Video Item Styles */
        .video-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background-color: white;
            padding: 15px;
            margin-bottom: 15px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            cursor: pointer;
            transition: transform 0.3s ease;
        }

        .video-item:hover {
            transform: scale(1.02);
        }

        .video-info {
            display: flex;
            align-items: center;
            flex: 1;
        }

        .video-number {
            font-size: 24px;
            font-weight: bold;
            margin-right: 15px;
            color: #4CAF50;
        }

        .video-details {
            max-width: 80%;
        }

        .video-title {
            font-size: 18px;
            font-weight: 600;
            margin: 0;
        }

        .video-description {
            font-size: 14px;
            color: #666;
        }

        /* Watch Button */
        .watch-btn {
            background-color: #4f9cfa;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        .watch-btn:hover {
            background-color: #45a049;
        }

        /* Modal Styles */
        .video-modal {
            display: none;
            position: fixed;
            z-index: 1;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0, 0, 0, 0.5);
            justify-content: center;
            align-items: center;
        }

        .modal-content {
            background-color: white;
            padding: 20px;
            border-radius: 8px;
            width: 90%;
            max-width: 900px;
            text-align: center;
        }

        .close-btn {
            position: absolute;
            top: 10px;
            right: 20px;
            font-size: 30px;
            cursor: pointer;
        }

        .close-video-btn {
            background-color: #f44336;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 5px;
            font-size: 16px;
            cursor: pointer;
            margin-top: 20px;
        }

        .close-video-btn:hover {
            background-color: #d32f2f;
        }
    </style>
  

   <asp:Panel ID="Panel1" runat="server" ScrollBars="Both">
    
    <!-- Video Repeater -->
    <asp:Repeater ID="videoRepeater" runat="server" DataSourceID="SqlDataSource1" OnItemDataBound="videoRepeater_ItemDataBound">
        <HeaderTemplate>
        </HeaderTemplate>
        <ItemTemplate>
            <div class="video-list-container">
                <div class="video-item">
                    <div class="video-info">
                        <div class="video-number"><%# Eval("numOfvid") %></div>
                        <div class="video-details">
                            <h3 class="video-title"><%# Eval("title") %></h3>
                            <p class="video-description"><%# Eval("description") %></p>
                        </div>
                    </div>
                    <asp:Button class="watch-btn" ID="btnWatch" runat="server" OnClick="btnWatch_Click" Text="Watch" />
                </div>
            </div>
        </ItemTemplate>
    </asp:Repeater>
</asp:Panel>
    <!-- Modal -->
    <div id="videoModal" class="video-modal">
        <div class="modal-content">
            <span class="close-btn" onclick="closeModal()">&times;</span>
            <div id="videoContainer"></div>
        </div>
    </div>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:Inventry_ModuleDBConnectionString %>" SelectCommand="SELECT * FROM [CourseUpload] WHERE ([cid] = @cid) ORDER BY [numOfvid]">
        <SelectParameters>
            <asp:QueryStringParameter Name="cid" QueryStringField="cid" Type="Int32" />
        </SelectParameters>
    </asp:SqlDataSource>

<script type="text/javascript">
    // Open the modal and display the video
    function showVideo(videoUrl) {
        var modal = document.getElementById('videoModal');
        var videoContainer = document.getElementById('videoContainer');

        // Check if the video URL points to a YouTube video or a local video file
        if (videoUrl.indexOf("youtube.com") !== -1 || videoUrl.indexOf("youtu.be") !== -1) {
            // If it's a YouTube video, embed it using an iframe
            videoContainer.innerHTML = "<iframe width='560' height='315' src='" + videoUrl + "' frameborder='0' allowfullscreen></iframe>";
        } else if (videoUrl.endsWith(".mp4")) {
            // If it's a local MP4 file, use the video tag
            videoContainer.innerHTML = "<video width='560' height='315' controls><source src='../Instructor/dashboard/UploadedPerVideo/" + videoUrl + "' type='video/mp4'>Your browser does not support the video tag.</video>";
        } else {
            // Optionally, handle other types of video sources here
            videoContainer.innerHTML = "Unsupported video format.";
        }

        // Show the modal
        modal.style.display = 'block';
    }

    // Close the modal
    function closeModal() {
        var modal = document.getElementById('videoModal');
        var videoContainer = document.getElementById('videoContainer');

        // Clear the video container to stop the video when modal is closed
        videoContainer.innerHTML = "";

        // Hide the modal
        modal.style.display = 'none';
    }
</script>

    
</asp:Content>
