<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Bienvenida.aspx.cs" Inherits="Ejercicio14_Tema8_ComunicPags.Bienvenida" %>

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
        .mensaje {
            margin-bottom: 16px;
            margin-left: 36px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="contenedor">
            <h2>Ejercicio 14 - PVisual - Comunicación entre páginas web</h2>
            <div class="mensaje">
                <asp:Label ID="lblBienvenida" runat="server" Text=""></asp:Label>
            </div>
            <div>
                <asp:LinkButton ID="lnkVolver" runat="server" PostBackUrl="~/IntroducirDatos.aspx">Volver</asp:LinkButton>
            </div>
        </div>
    </form>
</body>
</html>
