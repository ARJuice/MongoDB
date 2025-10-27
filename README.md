# Employee Management System - MERN Stack

## 📦 Backend Setup Complete

This application has a complete REST API backend for Employee Management with MongoDB Atlas integration.

---

## 🚀 Quick Start Guide

### **Step 1: Install Dependencies**
Open PowerShell in the project directory and run:
```powershell
npm install
```

This will install:
- `express` - Web framework
- `mongoose` - MongoDB ODM
- `cors` - Cross-Origin Resource Sharing
- `dotenv` - Environment variable management

---

### **Step 2: Set Up MongoDB Atlas**

#### 2.1 Create MongoDB Atlas Account
1. Go to [https://www.mongodb.com/cloud/atlas](https://www.mongodb.com/cloud/atlas)
2. Click "Try Free" and sign up
3. Complete email verification

#### 2.2 Create a Free Cluster
1. Click "Build a Database"
2. Choose "FREE" (M0 Sandbox - 512MB storage)
3. Select your preferred cloud provider (AWS/Google Cloud/Azure)
4. Choose a region closest to you
5. Name your cluster (or keep default)
6. Click "Create Cluster" (takes 3-5 minutes)

#### 2.3 Create Database User
1. In the left sidebar, click "Database Access"
2. Click "Add New Database User"
3. Choose "Password" authentication method
4. Enter username: `admin` (or your choice)
5. Enter a strong password (SAVE THIS!)
6. Database User Privileges: Select "Read and write to any database"
7. Click "Add User"

#### 2.4 Whitelist IP Address
1. In the left sidebar, click "Network Access"
2. Click "Add IP Address"
3. Click "Allow Access from Anywhere" (adds `0.0.0.0/0`)
   - ⚠️ For production, use your specific IP address
4. Click "Confirm"

#### 2.5 Get Connection String
1. Go back to "Database" in the left sidebar
2. Click "Connect" button on your cluster
3. Select "Connect your application"
4. Driver: Node.js, Version: 4.1 or later
5. Copy the connection string, it looks like:
   ```
   mongodb+srv://<username>:<password>@cluster0.xxxxx.mongodb.net/?retryWrites=true&w=majority
   ```

---

### **Step 3: Configure Environment Variables**

1. Open the `.env` file in your project root
2. Replace the placeholder values with your actual MongoDB credentials:

```env
MONGODB_URI=mongodb+srv://admin:YourPassword123@cluster0.xxxxx.mongodb.net/employeeDB?retryWrites=true&w=majority
PORT=3000
```

**Important:**
- Replace `admin` with your database username
- Replace `YourPassword123` with your actual password
- Replace `cluster0.xxxxx` with your actual cluster URL
- Keep `employeeDB` as the database name (or change if needed)

---

### **Step 4: Run the Application**

Start the server:
```powershell
node app.js
```

You should see:
```
✅ MongoDB Connected Successfully
🚀 Server is running on http://localhost:3000
```

---

## 📡 API Endpoints

### **1. Get All Employees**
- **Method:** GET
- **URL:** `http://localhost:3000/api/employeelist`
- **Response:**
  ```json
  {
    "success": true,
    "count": 2,
    "data": [
      {
        "_id": "507f1f77bcf86cd799439011",
        "name": "John Doe",
        "location": "New York",
        "position": "Developer",
        "salary": 75000
      }
    ]
  }
  ```

### **2. Get Single Employee**
- **Method:** GET
- **URL:** `http://localhost:3000/api/employeelist/:id`
- **Example:** `http://localhost:3000/api/employeelist/507f1f77bcf86cd799439011`

### **3. Add New Employee**
- **Method:** POST
- **URL:** `http://localhost:3000/api/employeelist`
- **Body (JSON):**
  ```json
  {
    "name": "Jane Smith",
    "location": "San Francisco",
    "position": "Manager",
    "salary": 90000
  }
  ```

### **4. Update Employee**
- **Method:** PUT
- **URL:** `http://localhost:3000/api/employeelist/:id`
- **Body (JSON):**
  ```json
  {
    "name": "Jane Smith",
    "location": "Los Angeles",
    "position": "Senior Manager",
    "salary": 95000
  }
  ```

### **5. Delete Employee**
- **Method:** DELETE
- **URL:** `http://localhost:3000/api/employeelist/:id`

---

## 🧪 Testing the API

### Using PowerShell (Invoke-WebRequest)

**Get all employees:**
```powershell
Invoke-WebRequest -Uri "http://localhost:3000/api/employeelist" -Method GET
```

**Add new employee:**
```powershell
$body = @{
    name = "John Doe"
    location = "New York"
    position = "Developer"
    salary = 75000
} | ConvertTo-Json

Invoke-WebRequest -Uri "http://localhost:3000/api/employeelist" -Method POST -Body $body -ContentType "application/json"
```

### Using Browser Extensions
- Install Postman or Thunder Client (VS Code extension)
- Test all endpoints easily

---

## 📁 Project Structure

```
Casestudy2/
├── app.js              # Main backend server file
├── .env                # Environment variables (MongoDB connection)
├── .gitignore          # Git ignore file
├── package.json        # Node.js dependencies
├── dist/
│   └── Frontend/       # Pre-built Angular frontend (DO NOT MODIFY)
└── README.md          # This file
```

---

## 🛠️ Technologies Used

- **Backend:** Node.js, Express.js
- **Database:** MongoDB Atlas (Cloud)
- **ODM:** Mongoose
- **Frontend:** Angular (Pre-built)

---

## 🔧 Troubleshooting

### Cannot connect to MongoDB
- Check if your IP is whitelisted in Network Access
- Verify username and password in `.env` file
- Ensure connection string format is correct

### Port 3000 already in use
- Change PORT in `.env` file to another port (e.g., 3001)
- Or stop the process using port 3000

### Module not found errors
- Run `npm install` again
- Delete `node_modules` folder and run `npm install`

---

## 📝 Notes

- The frontend is pre-built and located in `dist/Frontend`
- Do not modify files in the `dist` folder
- Always keep `.env` file secure and never commit it to Git
- The `.gitignore` file is set up to exclude sensitive files

---

## ✅ Checklist

- [ ] Node.js installed
- [ ] Dependencies installed (`npm install`)
- [ ] MongoDB Atlas account created
- [ ] Cluster created and running
- [ ] Database user created
- [ ] IP address whitelisted
- [ ] `.env` file configured with connection string
- [ ] Server starts successfully
- [ ] MongoDB connection successful

---

## 📞 Support

If you encounter any issues, check:
1. MongoDB Atlas dashboard for cluster status
2. Network Access settings
3. Database user credentials
4. Console logs for error messages

---

**Happy Coding! 🎉**
