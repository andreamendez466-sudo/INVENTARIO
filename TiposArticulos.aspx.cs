using System;
using System.Configuration;
using System.Data.SqlClient;

namespace IventarioProyecto
{
    public partial class TiposArticulos : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LlenarGrid();
        }

        private void LlenarGrid()
        {
            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["conexion"].ConnectionString))
            using (SqlCommand cmd = new SqlCommand("SELECT * FROM TiposArticulos", con))
            {
                con.Open();
                GridView1.DataSource = cmd.ExecuteReader();
                GridView1.DataBind();
            }
        }

        protected void bagregar_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["conexion"].ConnectionString))
            using (SqlCommand cmd = new SqlCommand("INSERT INTO TiposArticulos (descripcion) VALUES (@descripcion)", con))
            {
                cmd.Parameters.AddWithValue("@descripcion", tdescripcion.Text);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            LlenarGrid();
        }

        protected void bmodificar_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["conexion"].ConnectionString))
            using (SqlCommand cmd = new SqlCommand("UPDATE TiposArticulos SET descripcion=@descripcion WHERE id=@id", con))
            {
                cmd.Parameters.AddWithValue("@id", tcodigo.Text);
                cmd.Parameters.AddWithValue("@descripcion", tdescripcion.Text);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            LlenarGrid();
        }

        protected void beliminar_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["conexion"].ConnectionString))
            using (SqlCommand cmd = new SqlCommand("DELETE FROM TiposArticulos WHERE id=@id", con))
            {
                cmd.Parameters.AddWithValue("@id", tcodigo.Text);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            LlenarGrid();
        }
    }
}

