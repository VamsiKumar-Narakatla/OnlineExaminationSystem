# Online Examination System  
[![Java](https://img.shields.io/badge/Java-21-blue)]()  
[![MySQL](https://img.shields.io/badge/MySQL-Database-orange)]()

A simple and fully functional Online Examination System built using **Java**, **JSP**, **Servlets**, **MySQL**, and **Tomcat**.  
This project allows students to take exams online and provides admin functionality to add and manage questions.

---

## 🚀 Features

### 👤 **User Features**
- User Login & Registration  
- Email + Password authentication  
- View list of available exams  
- Start exam (15 questions → 15 minutes timer)  
- Back button disabled during exam (secure mode)  
- Auto-submit exam when timer ends  
- Submit answers and view result  
- Pass/Fail logic  
  - **Score > 7 = PASS**  
  - **Score ≤ 7 = FAIL**  
- Completed exams are marked as “Completed”

### 🛠 **Admin Features**
- Admin Login  
- Admin Dashboard  
- Add new questions to any exam  
- Manage exam content  

---

## 🖥️ Technology Stack

| Component | Technology |
|----------|------------|
| Backend  | Java Servlet, JSP |
| Frontend | JSP + HTML + CSS |
| Database | MySQL |
| Server   | Apache Tomcat 9 |
| Build    | Maven |
| JDK      | JDK 21 compatible |

---

## 📁 Project Structure

```
OnlineExaminationSystem/
│
├── src/main/java/com/onlineexam/
│   ├── servlet/           # All Servlets
│   ├── dao/               # Database Access Objects
│   ├── model/             # POJO Classes
│   └── DBConnection.java  # Database connection setup
│
├── src/main/webapp/
│   ├── jsp/               # All JSP pages
│   │   ├── index.jsp
│   │   ├── login.jsp
│   │   ├── register.jsp
│   │   ├── admin-login.jsp
│   │   ├── admin-dashboard.jsp
│   │   ├── add-question.jsp
│   │   ├── list-exams.jsp
│   │   ├── exam.jsp
│   │   └── result.jsp
│   │
│   ├── css/style.css      # Main stylesheet
│   └── WEB-INF/web.xml    # Servlet mappings
│
└── pom.xml                # Maven configuration
```

---

## 🛢️ Database Setup

Run the following SQL commands:

CREATE DATABASE online_exam;

CREATE TABLE users(
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(100),
  email VARCHAR(100),
  password VARCHAR(255)
);

CREATE TABLE exams(
  id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(100),
  durationMinutes INT
);

CREATE TABLE questions(
  id INT AUTO_INCREMENT PRIMARY KEY,
  exam_id INT,
  question_text TEXT,
  option_a VARCHAR(255),
  option_b VARCHAR(255),
  option_c VARCHAR(255),
  option_d VARCHAR(255),
  correct_option CHAR(1)
);

CREATE TABLE results(
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT,
  exam_id INT,
  score INT,
  total INT,
  submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

---

## ❤️ Author  

**Developed by:** Vamsi Kumar  
**LinkedIn:** https://www.linkedin.com/in/vamsi-kumar  
