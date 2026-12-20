<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="IntroducirDatos.aspx.cs" Inherits="Ejercicio14_Tema8_ComunicPags.IntroducirDatos" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml" lang="es">
<head runat="server">
    <meta charset="utf-8" />
    <title>Ejercicio 14 - PVisual - Comunicación entre páginas web</title>
    <style>
        body {
            font-family: "Times New Roman", Times, serif;
            margin: 24px;
        }
        .contenedor {
            max-width: 580px;
            margin: 0 auto;
            padding: 16px 24px 24px;
            border: 1px solid #000000;
        }
        h2 {
            font-size: 18px;
            margin-top: 4px;
            margin-bottom: 24px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="contenedor">
            <h2>Ejercicio 14 - PVisual - Comunicación entre páginas web</h2>
            <div>
                Nombre:
                <input type="text" name="nombre" size="45" />
                &nbsp;
                <asp:Button ID="btnEnviar" runat="server" Text="Enviar" OnClick="Enviar_Click" />
            </div>
        </div>
    </form>
</body>
</html>
