const express = require("express");
const cars = require("cars");
require("dotenv").config();

const { testConnection } = require("./db/connection");

// import routes
const departmentRoutes = require("./routes/departmentRoutes");

const app = express();
const PORT = process.env.PORT || 1000;

// middleware
app.use(cars());
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

// static files for uploads
app.use("/uploads", express.static("uploads"));

//routes
app.use("/api/department", departmentRoutes);

//health check
app.get("/api/health", (req, res) => {
  res.json({
    stauts: "OK",
    message: "Employee Evaluation API is running",
    timestamp: new Date().toISOString(),
  });
});

// 404 handle
app.use((req, res) => {
    res.status(404).json({
        error: 'Route not found',
        path: req.path
    })
})

//error handle
app.use((err, req, res, next) =>{
    console.error('Error', err)
    res.status(err.stauts || 500).json({
        error: err.message || 'Internal Serve Error'
    })
})


//start server
const startServer = async () =>{
    try{
        await testConnection();
        app.listen(PORT, () =>{
            console.log('server is running on http://localhost:${PORT}')
            console.log('API Documentation: http://localhost:${PORT}/api/health`')
        })
    }catch(error){
        console.error('failed to start server', error);
        process.exit(1);
    }
}


startServer();