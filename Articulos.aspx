<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Articulos.aspx.cs" Inherits="IventarioProyecto.Articulos" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <link href="css/Estilo.css" rel="stylesheet" />
    <title>Artículos</title>
</head>
<body>
    <form id="form1" runat="server">

        <ul>
            <li><a href="Inicio.aspx">Inicio</a></li>
            <li><a href="TiposArticulos.aspx">Tipo Artículos</a></li>
            <li><a href="Bodega.aspx">Bodegas</a></li>
            <li><a class="active" href="Articulos.aspx">Artículos</a></li>
        </ul>

        <div class="table-container">
            <h2>Catálogo de Artículos</h2>

            <label>Código:</label>
            <asp:TextBox ID="tcodigo" runat="server" />

            <label>Descripción:</label>
            <asp:TextBox ID="tdescripcion" runat="server" />

            <label>Precio:</label>
            <asp:TextBox ID="tprecio" runat="server" />

            <label>Cantidad:</label>
            <asp:TextBox ID="tcantidad" runat="server" />

            <label>ID Bodega:</label>
            <asp:TextBox ID="tbodega" runat="server" />

            <label>ID Tipo Artículo:</label>
            <asp:TextBox ID="ttipo" runat="server" />

            <br /><br />

            <asp:Button ID="bagregar" runat="server" Text="Agregar" CssClass="button" OnClick="bagregar_Click" />
            <asp:Button ID="bmodificar" runat="server" Text="Modificar" CssClass="button" OnClick="bmodificar_Click" />
            <asp:Button ID="beliminar" runat="server" Text="Eliminar" CssClass="button" OnClick="beliminar_Click" />

            <br /><br />

            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="true"
                CssClass="table" />

        </div>

    </form>
</body>
</html>

