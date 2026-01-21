const express = require('express');
const app = express();
const PORT = process.env.PORT || 80;

app.get('/', (req, res) => {
  res.send('Hello from AWS ECS!');
});

app.get('/health', (req, res) => {
  res.status(200).send('OK');
});

// Basic 404 error handling for undefined routes
app.use((req, res, next) => {
  res.status(404).send('404: Not Found');
});

app.listen(PORT, () => {
  console.log(`Application running on port ${PORT}`);
});
