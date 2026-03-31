# Hospital Bank Management System

A full-stack MERN (MongoDB, Express, React, Node.js) application for managing hospital operations including patient records, doctor management, appointments, blood banking, medicine inventory, and medical orders.

## 🎯 Overview

The Hospital Bank Management System is a comprehensive digital solution designed to streamline hospital operations and services. It provides features for patient registration, doctor management, appointment scheduling, blood bank inventory management, medicine procurement, and administrative controls.

## ✨ Features

### Patient Features
- User registration and authentication
- Patient profile management
- View available doctors and specializations
- Book and manage appointments
- Access medical records
- Browse available medicines and blood stocks
- Place medicine orders
- Request blood donations/transfusions

### Doctor Features
- Doctor registration and login
- Access patient appointments
- Manage appointment schedules
- View appointment details

### Admin Features
- Administrative dashboard
- User management (patients, doctors, staff)
- Blood bank inventory management
- Medicine inventory management
- Appointment oversight
- Order management
- System configuration and monitoring

### General Features
- Secure authentication with JWT tokens
- Password encryption using bcryptjs
- Role-based access control (Patient, Doctor, Admin)
- Blood stock tracking
- Medicine inventory system
- Order management system
- Built-in chatbot widget support
- RESTful API architecture
- CORS-enabled for cross-origin requests

## 🏗️ Project Structure

```
HOSPITAL_BANK_MERN/
├── backend/
│   ├── src/
│   │   ├── app.js                 # Express app configuration
│   │   ├── server.js              # Entry point for backend
│   │   ├── createAdmin.js         # Admin creation script
│   │   ├── seed.js                # Database seeding script
│   │   ├── config/
│   │   │   └── db.js              # MongoDB configuration
│   │   ├── controllers/           # Business logic
│   │   │   ├── authController.js
│   │   │   ├── patientController.js
│   │   │   ├── doctorController.js
│   │   │   ├── appointmentController.js
│   │   │   ├── bloodController.js
│   │   │   ├── medicineController.js
│   │   │   ├── orderController.js
│   │   │   └── adminController.js
│   │   ├── middlewares/           # Custom middleware
│   │   │   ├── auth.js            # JWT authentication
│   │   │   ├── adminAuth.js       # Admin authorization
│   │   │   ├── errorHandler.js    # Error handling
│   │   │   ├── validate.js        # Request validation
│   │   │   └── validateObjectId.js
│   │   ├── models/                # Mongoose schemas
│   │   │   ├── User.js
│   │   │   ├── Patient.js
│   │   │   ├── Doctor.js
│   │   │   ├── Admin.js
│   │   │   ├── Appointment.js
│   │   │   ├── BloodRequest.js
│   │   │   ├── BloodStock.js
│   │   │   ├── Medicine.js
│   │   │   ├── Order.js
│   │   │   └── index.js
│   │   ├── routes/                # API endpoints
│   │   │   ├── authRoutes.js
│   │   │   ├── patientRoutes.js
│   │   │   ├── doctorRoutes.js
│   │   │   ├── appointmentRoutes.js
│   │   │   ├── bloodRoutes.js
│   │   │   ├── medicineRoutes.js
│   │   │   ├── orderRoutes.js
│   │   │   └── adminRoutes.js
│   │   └── utils/
│   │       └── generateToken.js   # JWT token generation
│   └── package.json
│
├── frontend/
│   ├── src/
│   │   ├── App.jsx                # Main React component
│   │   ├── main.jsx               # React entry point
│   │   ├── styles.css             # Global styles
│   │   ├── api/
│   │   │   └── client.js          # Axios HTTP client
│   │   ├── components/            # Reusable components
│   │   │   ├── Nav.jsx
│   │   │   ├── Footer.jsx
│   │   │   ├── ChatbotWidget.jsx
│   │   │   └── ProtectedRoute.jsx
│   │   ├── context/               # React context
│   │   │   └── AuthContext.jsx    # Authentication state
│   │   └── pages/                 # Page components
│   │       ├── Home.jsx
│   │       ├── Login.jsx
│   │       ├── Register.jsx
│   │       ├── AdminDashboard.jsx
│   │       ├── AdminLogin.jsx
│   │       ├── StaffDashboard.jsx
│   │       ├── PublicDashboard.jsx
│   │       ├── Doctors.jsx
│   │       ├── Appointments.jsx
│   │       ├── BloodStock.jsx
│   │       ├── Medicines.jsx
│   │       └── Orders.jsx
│   ├── public/
│   ├── index.html
│   ├── vite.config.js
│   └── package.json
│
└── README.md                       # This file
```

## 🚀 Getting Started

### Prerequisites

- Node.js (v14 or higher)
- npm or yarn
- MongoDB (local or cloud - MongoDB Atlas)
- Git

### Backend Setup

1. Navigate to the backend directory:
   ```bash
   cd backend
   ```

2. Install dependencies:
   ```bash
   npm install
   ```

3. Create a `.env` file in the backend directory with the following variables:
   ```
   PORT=5000
   MONGODB_URI=mongodb://localhost:27017/hospital_bank
   JWT_SECRET=your_jwt_secret_key
   CORS_ORIGIN=http://localhost:5173
   ```

4. (Optional) Seed the database:
   ```bash
   npm run seed
   ```

5. (Optional) Create an admin user:
   ```bash
   npm run create-admin
   ```

6. Start the development server:
   ```bash
   npm run dev
   ```

   Or start in production mode:
   ```bash
   npm start
   ```

The backend server will run on `http://localhost:5000` (or the port specified in `.env`)

### Frontend Setup

1. Navigate to the frontend directory:
   ```bash
   cd frontend
   ```

2. Install dependencies:
   ```bash
   npm install
   ```

3. Start the development server:
   ```bash
   npm run dev
   ```

   The frontend will typically run on `http://localhost:5173`

4. Build for production:
   ```bash
   npm run build
   ```

5. Preview production build:
   ```bash
   npm run preview
   ```

## 📝 API Endpoints

### Authentication
- `POST /api/auth/register` - Register a new user
- `POST /api/auth/login` - Login user
- `GET /api/auth/me` - Get current user info (protected)

### Patients
- `GET /api/patients` - Get all patients
- `POST /api/patients` - Create new patient
- `GET /api/patients/:id` - Get patient details
- `PUT /api/patients/:id` - Update patient
- `DELETE /api/patients/:id` - Delete patient

### Doctors
- `GET /api/doctors` - Get all doctors
- `POST /api/doctors` - Create new doctor
- `GET /api/doctors/:id` - Get doctor details
- `PUT /api/doctors/:id` - Update doctor
- `DELETE /api/doctors/:id` - Delete doctor

### Appointments
- `GET /api/appointments` - Get appointments
- `POST /api/appointments` - Book appointment
- `GET /api/appointments/:id` - Get appointment details
- `PUT /api/appointments/:id` - Update appointment
- `DELETE /api/appointments/:id` - Cancel appointment

### Blood Management
- `GET /api/blood/stock` - Get blood stock inventory
- `POST /api/blood/request` - Request blood
- `GET /api/blood/requests` - Get blood requests
- `PUT /api/blood/:id` - Update blood stock

### Medicines
- `GET /api/medicines` - Get all medicines
- `POST /api/medicines` - Add medicine
- `GET /api/medicines/:id` - Get medicine details
- `PUT /api/medicines/:id` - Update medicine
- `DELETE /api/medicines/:id` - Delete medicine

### Orders
- `GET /api/orders` - Get all orders
- `POST /api/orders` - Create order
- `GET /api/orders/:id` - Get order details
- `PUT /api/orders/:id` - Update order
- `DELETE /api/orders/:id` - Cancel order

### Admin
- `GET /api/admin/dashboard` - Admin dashboard data
- `GET /api/admin/users` - Manage users
- `PUT /api/admin/users/:id` - Update user status

## 🔐 Authentication & Authorization

The application uses JWT (JSON Web Tokens) for authentication:

1. **JWT Token** - Generated upon login, includes user ID and role
2. **Protected Routes** - API endpoints use `protect` middleware to verify JWT tokens
3. **Role-Based Access** - Different endpoints have different permission levels:
   - **Patient** - Can manage own profile and appointments
   - **Doctor** - Can view appointments and patient info
   - **Admin** - Full access to all resources

## 🛠️ Technologies Used

### Backend
- **Express.js** - Web framework
- **MongoDB** - NoSQL database
- **Mongoose** - ODM for MongoDB
- **JWT** - Authentication
- **bcryptjs** - Password encryption
- **CORS** - Cross-origin resource sharing
- **Nodemon** - Development auto-reload
- **dotenv** - Environment variables

### Frontend
- **React 18** - UI library
- **React Router DOM** - Client-side routing
- **Axios** - HTTP client
- **Vite** - Build tool and dev server
- **CSS** - Styling

## 📦 Installation & Setup in Detail

### 1. Clone the repository
```bash
git clone <repository-url>
cd HOSPITAL_BANK_MERN
```

### 2. Backend Configuration
```bash
cd backend
npm install
```

Create `.env`:
```
PORT=5000
MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/hospital_bank?retryWrites=true&w=majority
JWT_SECRET=your-secret-key-here
CORS_ORIGIN=http://localhost:5173
```

### 3. Frontend Configuration
```bash
cd ../frontend
npm install
```

### 4. Run Both Servers

**Terminal 1 - Backend:**
```bash
cd backend
npm run dev
```

**Terminal 2 - Frontend:**
```bash
cd frontend
npm run dev
```

## 🧪 Testing

To test the API endpoints, you can use:
- Postman
- Thunder Client
- VS Code REST Client extension
- cURL commands

Example:
```bash
curl -X POST http://localhost:5000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "name": "John Doe",
    "email": "john@example.com",
    "password": "password123",
    "role": "patient"
  }'
```

## 📋 Environment Variables

### Backend (.env)
```
PORT=5000
MONGODB_URI=your_mongodb_connection_string
JWT_SECRET=your_jwt_secret
CORS_ORIGIN=http://localhost:5173
NODE_ENV=development
```

### Frontend
The frontend configuration is in `vite.config.js` and typically points to `http://localhost:5000` for API calls.

## � Deployment to Vercel

This project is ready to be deployed on Vercel. We provide comprehensive deployment guides:

### Quick Deployment (5 minutes)
See [QUICK_START_DEPLOY.md](./QUICK_START_DEPLOY.md) for a quick guide to deploy both frontend and backend to Vercel.

### Detailed Deployment Guide
See [DEPLOYMENT.md](./DEPLOYMENT.md) for detailed step-by-step instructions with multiple deployment options:
- Deploy both frontend and backend on Vercel (monorepo)
- Deploy frontend on Vercel and backend on Railway/Render

### Deployment Checklist
Use [DEPLOYMENT_CHECKLIST.md](./DEPLOYMENT_CHECKLIST.md) to ensure everything is configured properly before deployment.

### Pre-Deployment Checks

**Windows Users:**
```bash
.\check-deployment.ps1
```

**Linux/Mac Users:**
```bash
bash check-deployment.sh
```

### Key Deployment Configuration Files
- `vercel.json` - Root Vercel configuration
- `backend/vercel.json` - Backend Vercel configuration for serverless functions
- `.nvmrc` - Node.js version specification
- `.gitignore` - Git ignore rules

## 🐛 Troubleshooting

### MongoDB Connection Issues
- Ensure MongoDB is running locally or check your cloud connection string
- Verify MONGODB_URI in `.env` file
- Check firewall settings for port 27017

### Port Already in Use
```bash
# For Windows (PowerShell)
Get-Process -Id (Get-NetTCPConnection -LocalPort 5000).OwningProcess | Stop-Process

# For Linux/Mac
lsof -ti:5000 | xargs kill -9
```

### CORS Errors
- Verify `CORS_ORIGIN` in backend `.env` matches your frontend URL
- Check that the frontend is making requests to the correct backend address

### Modules Not Found
```bash
# Clear node_modules and reinstall
rm -r node_modules package-lock.json
npm install
```

### Deployment Issues
- Check [DEPLOYMENT.md](./DEPLOYMENT.md) for detailed troubleshooting
- Review Vercel dashboard logs for specific error messages
- Ensure all environment variables are set correctly

## 📄 License

This project is part of a college semester 4 assignment.

## 👨‍💻 Contributing

For any issues, bugs, or feature requests, please create an issue or submit a pull request.

## 📞 Support

For questions or support, please refer to the project documentation or contact the development team.

---

**Last Updated:** March 2026
**Version:** 0.1.0
#   H O S P I T A L - M A N A G E M E N T - S Y S T E M  
 