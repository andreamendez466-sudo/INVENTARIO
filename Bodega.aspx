<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Bodega.aspx.cs" Inherits="IventarioProyecto.Bodega" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <link href="css/Estilo.css" rel="stylesheet" />
    <title>Bodegas</title>

    <style>
        .form-box {
            width: 450px;
            padding: 20px;
            margin: 20px auto;
            background: #ffffff;
            border-radius: 10px;
            box-shadow: 0 0 10px gray;
        }

        .form-box input[type=text] {
            width: 95%;
            padding: 8px;
            margin-bottom: 15px;
            border: 1px solid gray;
            border-radius: 5px;
        }

        .form-box input[type=submit] {
            padding: 10px 20px;
            border: none;
            background: #2d89ef;
            color: white;
            cursor: pointer;
            border-radius: 5px;
            margin-right: 10px;
        }

        .form-box input[type=submit]:hover {
            background: #1b5fb8;
        }

        .grid {
            width: 80%;
            margin: auto;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <div>
            <ul>
                <li><a href="Inicio.aspx">Inicio</a></li>
                <li><a href="TiposArticulos.aspx">Tipo Articulos</a></li>
                <li><a class="active" href="Bodega.aspx">Bodegas</a></li>
                <li><a href="Articulos.aspx">Articulos</a></li>
            </ul>
        </div>

        <h2 style="text-align:center;">Catálogo de Bodegas</h2>

        <div class="form-box">

            <label>Código</label>
            <asp:TextBox ID="tcodigo" runat="server"></asp:TextBox>

            <label>Nombre de Bodega</label>
            <asp:TextBox ID="tnombre" runat="server"></asp:TextBox>

            <label>Ubicación</label>
            <asp:TextBox ID="tubicacion" runat="server"></asp:TextBox>

            <asp:Button ID="bguardar" runat="server" Text="Guardar" OnClick="bguardar_Click" />
            <asp:Button ID="bmodificar" runat="server" Text="Modificar" OnClick="bmodificar_Click" />
            <asp:Button ID="beliminar" runat="server" Text="Eliminar" OnClick="beliminar_Click" />

        </div>

        <div class="grid">
            <asp:GridView ID="GridView1" runat="server"
                AutoGenerateColumns="true"
                GridLines="Both"
                CellPadding="6"
                ForeColor="Black"
                BorderColor="Gray"
                BorderWidth="2px">
            </asp:GridView>
        </div>

    </form>
</body>
</html>

