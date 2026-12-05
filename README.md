# Edotree
Edotree — A full-stack Learning Management System (LMS) marketplace where instructors can create and sell courses, and students can discover, purchase, and learn online.
Edotree 🌳

Edotree is a full-stack Learning Management System (LMS) and e-learning marketplace where instructors can create, publish, and sell courses, and students can discover, purchase, and learn online.

📖 Overview

Edotree bridges the gap between educators and learners by providing an all-in-one platform for online education. Whether you are an instructor looking to monetize your expertise or a student eager to pick up new skills, Edotree streamlines course creation, payment processing, and progress tracking into a single, intuitive web application.

✨ Key Features

🎓 For Students

Course Marketplace: Browse, search, and filter courses by category, difficulty, rating, and price.

Course Preview: View detailed course syllabi, instructor bios, and free preview lessons before buying.

Cart & Seamless Checkout: Add courses to a cart and complete purchases securely.

Student Dashboard: Access enrolled courses, resume video lessons, and track completion progress.

Ratings & Reviews: Rate completed courses and share feedback with the community.

🧑‍🏫 For Instructors

Course Builder: Create and organize courses into structured sections and lectures (video, text, and downloadable resources).

Pricing & Monetization: Set custom pricing, offer discounts, and track total revenue and enrollments.

Instructor Dashboard: Monitor course performance, student engagement, and reviews in real time.

🛡️ Platform & Security

Role-Based Access Control (RBAC): Dedicated interfaces and permissions for Students, Instructors, and Administrators.

Authentication & Authorization: Secure user registration, login, and protected API routes.

Responsive Design: Optimized for desktop, tablet, and mobile learning.

🛠️ Tech Stack

(Replace the placeholders below with the technologies used in your project)

Frontend: [ React.js / Next.js / Tailwind CSS ]

Backend: [e.g., Node.js / Express.js ]

Database: [ MySQL]

Authentication: [Firebase Auth]

Payment Gateway: [Razorpay ]

Cloud & Media Storage: [ AWS S3]

📂 Project Structure

edotree/
├── client/                 # Frontend application
│   ├── public/             # Static assets
│   └── src/                # Components, pages, hooks, and state management
├── server/                 # Backend API
│   ├── config/             # Database and third-party service configs
│   ├── controllers/        # Route controllers
│   ├── middleware/         # Auth and error-handling middleware
│   ├── models/             # Database schemas/models
│   └── routes/             # API endpoints
├── .env.example            # Sample environment variables
├── package.json            # Dependencies and scripts
└── README.md               # Project documentation

## 🛠️ Installation & Setup

Follow these steps to run **Edotree** locally on your Windows machine.

### Prerequisites
* **Visual Studio** (2012 or later) with the **ASP.NET and web development** workload installed.
* **SQL Server** & **SQL Server Management Studio (SSMS)** (if your project uses a local database).

### Steps to Run

1. **Clone the repository**
   ```bash
   git clone https://github.com/deshmukhkartik85-del/localrepo.git

2. **Open the project in Visual Studio**
   * Launch **Visual Studio**.
   * Go to **File > Open > Web Site** (or **Project/Solution**) and select the cloned `Online_Course` / `Edotree` folder.

3. **Configure the Database (if applicable)**
   * Open **SQL Server Management Studio (SSMS)** and restore or attach your database.
   * Open the `Web.config` file in the root directory and update the `<connectionStrings>` tag with your local SQL Server instance name and database credentials.

4. **Restore Packages & Build**
   * Right-click the solution in the **Solution Explorer** and select **Restore NuGet Packages** (if any external libraries are used).
   * Press `Ctrl + Shift + B` to build the solution and ensure there are no errors.

5. **Run the Application**
   * Right-click `index.html` or your main `.aspx` landing page (such as `Login.aspx` or `Dashboard.aspx`) in the Solution Explorer and choose **Set As Start Page**.
   * Press **`F5`** (or click the **IIS Express** play button) to launch the site in your browser.
