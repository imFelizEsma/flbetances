const express = require('express');
const app = express();
const port = 3000;

app.get('/', (req, res) => {
  res.send('Hola Mundo - DevSecOps Esmarlin Feliz Febrero 2026!');
});

app.listen(port, '0.0.0.0', () => {
    console.log(`Servidor de NodeJS arrancado - Recibiendo tráfico externo`);
    console.log(`DNS público configurado via Ingress en Kubernetes: http://angular-app.solvextk.com`);
    console.log(`Contenedor escuchando (Network Binding 0.0.0.0) en puerto interno: ${port}`);
});