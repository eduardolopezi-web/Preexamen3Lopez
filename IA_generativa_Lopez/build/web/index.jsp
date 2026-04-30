<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Plataforma IA Generativa</title>
    
    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #1e3c72, #2a5298);
            margin: 0;
            padding: 0;
            color: white;
        }

        .container {
            width: 400px;
            margin: 80px auto;
            background: white;
            color: black;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0px 10px 25px rgba(0,0,0,0.3);
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
        }

        input, textarea {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            margin-bottom: 15px;
            border-radius: 8px;
            border: 1px solid #ccc;
        }

        input[type="submit"] {
            background: #2a5298;
            color: white;
            border: none;
            cursor: pointer;
            font-weight: bold;
        }

        input[type="submit"]:hover {
            background: #1e3c72;
        }

        .btn-link {
            display: block;
            text-align: center;
            margin-top: 15px;
            text-decoration: none;
            background: #28a745;
            color: white;
            padding: 10px;
            border-radius: 8px;
        }

        .btn-link:hover {
            background: #218838;
        }

        .header {
            text-align: center;
            margin-top: 30px;
        }

        .header h1 {
            margin: 0;
        }
    </style>
</head>

<body>

<div class="header">
    <h1>💡 Plataforma de Tips IA</h1>
    <p>Registro de consejos sobre Inteligencia Artificial Generativa</p>
</div>

<div class="container">
    <h2>Registrar Tip</h2>

    <form action="guardar.jsp" method="post">
        
        <label>Título</label>
        <input type="text" name="titulo" required>

        <label>Descripción</label>
        <textarea name="descripcion" rows="4" required></textarea>

        <input type="submit" value="Guardar Tip">
    </form>

    <a href="listar.jsp" class="btn-link">📋 Ver registros</a>
</div>

</body>
</html>