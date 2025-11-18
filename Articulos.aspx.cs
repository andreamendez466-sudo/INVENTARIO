using System;
using System.Configuration;
using System.Data.SqlClient;

namespace IventarioProyecto
{
    public partial class Articulos : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LlenarGrid();
        }

        private void LlenarGrid()
        {
            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["conexion"].ConnectionString))
            using (SqlCommand cmd = new SqlCommand("SELECT * FROM Articulos", con))
            {
                con.Open();
                GridView1.DataSource = cmd.ExecuteReader();
                GridView1.DataBind();
            }
        }

        protected void bagregar_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["conexion"].ConnectionString))
            using (SqlCommand cmd = new SqlCommand(
                "INSERT INTO Articulos (descripcion, precio, cantidad, idBodega, idTipoArticulo) " +
                "VALUES (@descripcion, @precio, @cantidad, @idBodega, @idTipoArticulo)", con))
            {
                cmd.Parameters.AddWithValue("@descripcion", tdescripcion.Text);
                cmd.Parameters.AddWithValue("@precio", tprecio.Text);
                cmd.Parameters.AddWithValue("@cantidad", tcantidad.Text);
                cmd.Parameters.AddWithValue("@idBodega", tbodega.Text);
                cmd.Parameters.AddWithValue("@idTipoArticulo", ttipo.Text);

                con.Open();
                cmd.ExecuteNonQuery();
            }
            LlenarGrid();
        }

        protected void bmodificar_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["conexion"].ConnectionString))
            using (SqlCommand cmd = new SqlCommand(
                "UPDATE Articulos SET descripcion=@descripcion, precio=@precio, cantidad=@cantidad, idBodega=@idBodega, idTipoArticulo=@idTipoArticulo WHERE id=@id", con))
            {
                cmd.Parameters.AddWithValue("@id", tcodigo.Text);
                cmd.Parameters.AddWithValue("@descripcion", tdescripcion.Text);
                cmd.Parameters.AddWithValue("@precio", tprecio.Text);
                cmd.Parameters.AddWithValue("@cantidad", tcantidad.Text);
                cmd.Parameters.AddWithValue("@idBodega", tbodega.Text);
                cmd.Parameters.AddWithValue("@idTipoArticulo", ttipo.Text);

                con.Open();
                cmd.ExecuteNonQuery();
            }
            LlenarGrid();
        }

        protected void beliminar_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["conexion"].ConnectionString))
            using (SqlCommand cmd = new SqlCommand("DELETE FROM Articulos WHERE id=@id", con))
            {
                cmd.Parameters.AddWithValue("@id", tcodigo.Text);

                con.Open();
                cmd.ExecuteNonQuery();
            }
            LlenarGrid();
        }
    }
}
