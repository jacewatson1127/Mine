<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>GSU Student Portal</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,sans-serif;
}

/* ---------------- LOGIN PAGE ---------------- */

#loginPage{
    display:flex;
    height:100vh;
}

.left{
    width:50%;
    background:linear-gradient(#2e95cb,#ffffff);
}

.logo{
    width:80px;
    margin:20px;
}

.welcome{
    margin:120px 0 0 50px;
    color:white;
}

.welcome h1{ font-size:60px; font-weight:300; }
.welcome h2{ font-size:50px; margin-top:20px; }
.welcome p{ margin-top:30px; font-style:italic; }

.right{
    width:50%;
    background:#f2f2f2;
    padding:40px 70px;
}

.right h1{
    font-size:70px;
    color:#4da3ff;
    font-weight:300;
}

.form-group{
    display:flex;
    align-items:center;
    margin:35px 0;
}

.form-group label{ width:120px; }

.form-group input{
    width:350px;
    height:60px;
    border:2px solid #666;
    border-radius:15px;
    padding:10px;
}

.login-btn{
    width:200px;
    height:50px;
    margin-left:120px;
    border:none;
    border-radius:10px;
    background:linear-gradient(#2e95cb,#ffffff);
    cursor:pointer;
}

/* ---------------- DASHBOARD ---------------- */

#dashboardPage{
    display:none;
    min-height:100vh;
    background:linear-gradient(#2e95cb,#ffffff);
}

header{
    display:flex;
    justify-content:space-between;
    align-items:center;
    padding:15px 25px;
}

.header-left{
    display:flex;
    align-items:center;
    gap:15px;
}

.header-left img{ width:60px; }

.header-left span{ color:white; }

.header-right{
    display:flex;
    align-items:center;
    gap:15px;
    color:white;
}

.header-right img{
    width:60px;
    height:60px;
    border-radius:50%;
}

.container{
    display:flex;
}

/* ---------------- MODERN SIDEBAR ---------------- */

.sidebar{
    width:220px;
    padding:15px 10px;
}

.sidebar ul{
    list-style:none;
    display:flex;
    flex-direction:column;
    gap:10px;
}

/* MENU ITEMS */
.sidebar li{
    background:rgba(50,70,93,0.9);
    color:white;
    text-align:left;
    padding:15px 18px;
    border-radius:12px;
    cursor:pointer;
    transition:0.3s ease;
    font-size:15px;
    display:flex;
    align-items:center;
    gap:10px;
    box-shadow:0 3px 6px rgba(0,0,0,0.2);
}

/* ICON STYLE (optional emoji spacing) */
.sidebar li::before{
    font-size:18px;
}

/* HOVER EFFECT */
.sidebar li:hover{
    background:linear-gradient(135deg,#4da3ff,#2e95cb);
    transform:translateX(5px);
    box-shadow:0 6px 12px rgba(0,0,0,0.3);
}

/* ACTIVE ITEM */
.sidebar li.active-menu{
    background:linear-gradient(135deg,#1e3c72,#2a5298);
    border-left:5px solid #ffffff;
    padding-left:13px;
}

/* CONTENT */
.content{
    flex:1;
    margin:20px;
    background:rgba(30,50,80,.5);
    color:white;
    padding:20px;
}

.section{
    display:none;
}

.active{
    display:block;
}
</style>
</head>

<body>

<!-- LOGIN PAGE -->
<div id="loginPage">

    <div class="left">
        <img src="D:\Files\images\GSU logo.png" class="logo">

        <div class="welcome">
            <h1>Welcome to...</h1>
            <h2>GSU Student Portal</h2>
            <p>Your Academic Journey Starts Here</p>
        </div>
    </div>

    <div class="right">

        <h1>Login</h1>

        <div class="form-group">
            <label>Name:</label>
            <input type="text">
        </div>

        <div class="form-group">
            <label>Password:</label>
            <input type="password">
        </div>

        <div class="form-group">
            <label>ID No:</label>
            <input type="text">
        </div>

        <button class="login-btn" onclick="login()">LOGIN</button>

    </div>

</div>

<!-- DASHBOARD -->
<div id="dashboardPage">

    <header>
        <div class="header-left">
            <img src="D:\Files\images\GSU logo.png">
            <span>GUIMARAS STATE UNIVERSITY</span>
        </div>

        <div class="header-right">
            <span>You</span>
            <img src="D:\Files\images\Smile.png">
        </div>
    </header>

    <div class="container">

        <!-- SIDEBAR -->
        <div class="sidebar">
            <ul>
            <ul>
    <li onclick="showSection('announcement', this)">📢 Announcement</li>
    <li onclick="showSection('grades', this)">📊 Grades</li>
    <li onclick="showSection('subject', this)">📚 Subject</li>
    <li onclick="showSection('assignment', this)">📝 Assignment</li>
    <li onclick="logout()">🚪 Logout</li>
</ul>
        </div>

        <!-- CONTENT -->
        <div class="content">

            <!-- ANNOUNCEMENT -->
            <div id="announcement" class="section active">
                <h2>📢 Announcement</h2>
                <p>No new announcements today.</p>
            </div>

            <!-- GRADES -->
            <div id="grades" class="section">
                <h2>📊 Grades</h2>
                <p>Your grades will appear here.</p>
            </div>

            <!-- SUBJECT -->
            <div id="subject" class="section">
                <h2>📚 Subjects</h2>
                <p>IT01 - Web Development</p>
                <p>IT02 - Programming</p>
            </div>

            <!-- ASSIGNMENT -->
            <div id="assignment" class="section">
                <h2>📝 Assignment</h2>

                <div class="subject">
                    <h3>IT01</h3>
                    <p>Make a User Friendly Interface</p>
                </div>

                <div class="cards">
                    <div class="card">
                        <h3>Submit in</h3>
                        <p>Google Drive</p>
                    </div>
                </div>
            </div>

        </div>

    </div>
</div>

<script>
function login(){
    document.getElementById("loginPage").style.display = "none";
    document.getElementById("dashboardPage").style.display = "block";
}

function showSection(sectionId, element){

    let sections = document.querySelectorAll(".section");
    sections.forEach(sec => sec.classList.remove("active"));

    document.getElementById(sectionId).classList.add("active");

    // remove active highlight from all menu items
    let items = document.querySelectorAll(".sidebar li");
    items.forEach(i => i.classList.remove("active-menu"));

    // add highlight to clicked item
    element.classList.add("active-menu");
}

function logout(){

    // Hide dashboard, show login
    document.getElementById("dashboardPage").style.display = "none";
    document.getElementById("loginPage").style.display = "flex";

    // Clear all input fields in login page
    let inputs = document.querySelectorAll("#loginPage input");
    inputs.forEach(input => input.value = "");

    // Reset sidebar active menu (optional cleanup)
    let items = document.querySelectorAll(".sidebar li");
    items.forEach(i => i.classList.remove("active-menu"));

    // Reset dashboard to default section (optional)
    showSection('announcement', null);
}
</script>

</body>
</html>