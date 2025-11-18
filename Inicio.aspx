<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Articulos.aspx.cs" Inherits="IventarioProyecto.Articulos" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Artículos</title>
    <link href="css/Estilo.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">

        <h2>Administración de Artículos</h2>
        <div>
            <label>Código:</label>
            <asp:TextBox ID="txtCodigo" runat="server"></asp:TextBox>
            <br /><br />

            <label>Descripción:</label>
            <asp:TextBox ID="txtDescripcion" runat="server"></asp:TextBox>
            <br /><br />

            <label>Precio:</label>
            <asp:TextBox ID="txtPrecio" runat="server"></asp:TextBox>
            <br /><br />

            <asp:Button ID="btnAgregar" runat="server" Text="Agregar" OnClick="btnAgregar_Click" />
            <asp:Button ID="btnModificar" runat="server" Text="Modificar" OnClick="btnModificar_Click" />
            <asp:Button ID="btnBorrar" runat="server" Text="Borrar" OnClick="btnBorrar_Click" />
        </div>

        <br /><br />

        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
            DataKeyNames="Codigo" OnSelectedIndexChanged="GridView1_SelectedIndexChanged">

            <Columns>
                <asp:BoundField DataField="Codigo" HeaderText="Código" />
                <asp:BoundField DataField="Descripcion" HeaderText="Descripción" />
                <asp:BoundField DataField="Precio" HeaderText="Precio" />

                <asp:CommandField ShowSelectButton="True" SelectText="Seleccionar" />
            </Columns>
        </asp:GridView>

    </form>
</body>
</html>
