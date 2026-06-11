const express = require("express");
const cors = require("cors");
const bodyParser = require("body-parser");
const { Pool } = require("pg");

const app = express();

app.use(cors());
app.use(express.json()); // better than bodyParser

const pool = new Pool({
    user: "sanu",
    host: "127.0.0.1",
    database: "ecommerece",
    password: "sanika123",
    port: 5433
});

// TEST ROUTE
app.get("/", (req, res) => {
    res.send("Server is running ✔");
});

// POST API
app.post("/submit", async (req, res) => {
    const { full_name, email, order_number, issue_type, priority, message } = req.body;

    try {
        await pool.query(
            `INSERT INTO support_requests 
            (full_name, email, order_number, issue_type, priority, message)
            VALUES ($1,$2,$3,$4,$5,$6)`,
            [full_name, email, order_number, issue_type, priority, message]
        );

        res.json({ message: "Data saved successfully!" });
    
    } catch (err) {
        console.error(err);
        res.status(500).json({ message: "Error saving data" });
    }
});

app.listen(3000, () => {
    console.log("Server running on http://localhost:3000");
});