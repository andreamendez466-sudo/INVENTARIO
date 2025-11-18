<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TiposArticulos.aspx.cs" Inherits="IventarioProyecto.TiposArticulos" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <link href="css/Estilo.css" rel="stylesheet" />
    <title>Tipos de Artículos</title>
</head>

<body>
<form id="form1" runat="server">

    <ul>
        <li><a href="Inicio.aspx">Inicio</a></li>
        <li><a class="active" href="TiposArticulos.aspx">Tipo Articulos</a></li>
        <li><a href="Bodega.aspx">Bodegas</a></li>
        <li><a href="Articulos.aspx">Articulos</a></li>
    </ul>

    <div class="table-container">
        <h2>Catálogo de Tipos de Artículos</h2>

        <label>Código:</label>
        <asp:TextBox ID="tcodigo" runat="server"></asp:TextBox>

        <label>Descripción:</label>
        <asp:TextBox ID="tdescripcion" runat="server"></asp:TextBox>

        <asp:Button ID="bagregar" runat="server" Text="Agregar" OnClick="bagregar_Click" />
        <asp:Button ID="bmodificar" runat="server" Text="Modificar" OnClick="bmodificar_Click" />
        <asp:Button ID="beliminar" runat="server" Text="Eliminar" OnClick="beliminar_Click" />

        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="true"></asp:GridView>
    </div>

</form>
</body>
</html>

