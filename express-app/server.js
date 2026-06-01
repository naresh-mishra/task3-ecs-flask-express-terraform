const express = require("express");
const app = express();

const PORT = 3000;

app.get("/", (req, res) => {
  res.json({
    message: "Express frontend is running"
  });
});

app.get("/health", (req, res) => {
  res.json({
    status: "healthy",
    service: "express"
  });
});

app.listen(PORT, "0.0.0.0", () => {
  console.log(`Server running on port ${PORT}`);
});