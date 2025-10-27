# 🚀 QUICK START GUIDE - Employee Management System

## ✅ What's Already Done
- ✅ Backend code completed in `app.js`
- ✅ Dependencies already installed (express, mongoose, cors, dotenv)
- ✅ Environment file template created (`.env`)
- ✅ Frontend build files ready in `dist/Frontend`

---

## 🔥 What You Need To Do Manually

### **1️⃣ Set Up MongoDB Atlas (15 minutes)**

#### Step 1: Create Account
- Visit: https://www.mongodb.com/cloud/atlas
- Click "Try Free" → Sign up with email
- Verify your email

#### Step 2: Create Free Cluster
- Click "Build a Database"
- Select **"M0 FREE"** tier (512MB)
- Choose cloud provider and region (pick closest to you)
- Click "Create Cluster" (wait 3-5 minutes)

#### Step 3: Create Database User
- Left sidebar → Click **"Database Access"**
- Click **"Add New Database User"**
- Authentication Method: **Password**
- Username: `admin` (or your choice)
- Password: Create a strong password (SAVE IT!)
- Privileges: **"Read and write to any database"**
- Click **"Add User"**

#### Step 4: Allow Network Access
- Left sidebar → Click **"Network Access"**
- Click **"Add IP Address"**
- Click **"Allow Access From Anywhere"** (for development)
- This adds `0.0.0.0/0`
- Click **"Confirm"**

#### Step 5: Get Connection String
- Left sidebar → Click **"Database"**
- Click **"Connect"** button on your cluster
- Choose **"Connect your application"**
- Driver: **Node.js**, Version: **4.1 or later**
- **COPY** the connection string:
  ```
  mongodb+srv://<username>:<password>@cluster0.xxxxx.mongodb.net/?retryWrites=true&w=majority
  ```

---

### **2️⃣ Configure Your .env File (2 minutes)**

1. Open the `.env` file in your project
2. Replace the placeholder with your actual connection string:

**Before:**
```env
MONGODB_URI=mongodb+srv://<username>:<password>@cluster0.xxxxx.mongodb.net/employeeDB?retryWrites=true&w=majority
```

**After (example):**
```env
MONGODB_URI=mongodb+srv://admin:MySecurePass123@cluster0.ab12cd.mongodb.net/employeeDB?retryWrites=true&w=majority
```

**Important:**
- Replace `<username>` with your database username (e.g., `admin`)
- Replace `<password>` with your actual password (e.g., `MySecurePass123`)
- Replace `cluster0.xxxxx` with your actual cluster URL
- Keep `employeeDB` as the database name

---

### **3️⃣ Run the Application (1 minute)**

Open PowerShell in your project folder and run:
```powershell
node app.js
```

**Expected Output:**
```
✅ MongoDB Connected Successfully
🚀 Server is running on http://localhost:3000
```

---

## 🎯 Test Your API

### Open Browser
Visit: `http://localhost:3000`

You should see your Angular frontend.

### Test API Endpoints

**Using PowerShell:**
```powershell
# Get all employees
Invoke-WebRequest -Uri "http://localhost:3000/api/employeelist" -Method GET | Select-Object -Expand Content
```

**Using Browser:**
Visit: `http://localhost:3000/api/employeelist`

You should see JSON response (empty array initially).

---

## 📊 API Endpoints Summary

| Method | Endpoint | Purpose |
|--------|----------|---------|
| GET | `/api/employeelist` | Get all employees |
| GET | `/api/employeelist/:id` | Get single employee |
| POST | `/api/employeelist` | Add new employee |
| PUT | `/api/employeelist/:id` | Update employee |
| DELETE | `/api/employeelist/:id` | Delete employee |

---

## 🐛 Common Issues & Fixes

### ❌ "MongoDB Connection Error"
**Solution:** 
- Check if MongoDB cluster is running (green status in Atlas)
- Verify IP is whitelisted (0.0.0.0/0 for development)
- Double-check username and password in `.env`
- Ensure no spaces in connection string

### ❌ "Cannot find module 'express'"
**Solution:**
```powershell
npm install
```

### ❌ "Port 3000 already in use"
**Solution:**
```powershell
# Find process using port 3000
Get-NetTCPConnection -LocalPort 3000

# Stop it or change PORT in .env to 3001
```

---

## ✨ Next Steps

1. ✅ Complete MongoDB Atlas setup
2. ✅ Update `.env` file with your connection string
3. ✅ Run `node app.js`
4. ✅ Test API endpoints
5. ✅ Access frontend at `http://localhost:3000`

---

## 📞 Need Help?

Check these in order:
1. MongoDB Atlas Dashboard - cluster status
2. Network Access - IP whitelist
3. Database Access - user credentials
4. Console logs - error messages

---

**Total Setup Time: ~20 minutes**

**Good Luck! 🎉**
