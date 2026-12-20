using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data.SqlClient;

namespace Sitio_Web
{
    public partial class añadir : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected bool FormularioCorrecto
        {
            get
            {
                bool bCorrecto = true;

                // Volvemos a dejar en blanco los comentarios
                et_Nombre.Text = "";
                et_Autor.Text = "";
                et_Archivo.Text = "";

                // Comprobamos el formulario
                if (sa_SubirArchivo.FileName.Length == 0)
                {
                    et_Archivo.Text = "* Error: Seleccione un archivo!!";
                    bCorrecto = false;
                }
                if (ct_Nombre.Text.Length == 0)
                {
                    et_Nombre.Text = "* Error: Escriba el nombre!!";
                    bCorrecto = false;
                }
                if (ct_Autor.Text.Length == 0)
                {
                    et_Autor.Text = "* Error: Escriba el autor!!";
                    bCorrecto = false;
                }

                return bCorrecto;
            }
        }

        protected void bt_Añadir_Click(object sender, EventArgs e)
        {
            if (FormularioCorrecto)
            {
                string sRutaSitioWeb = Server.MapPath("~/");

                // Subimos los archivos al servidor
                sa_SubirArchivo.PostedFile.SaveAs(sRutaSitioWeb + "fotos/" + sa_SubirArchivo.FileName);

                // Guardamos la información usando el servicio web
                string foto = "fotos/" + sa_SubirArchivo.FileName;
                string nombre = ct_Nombre.Text;
                string autor = ct_Autor.Text;

                string descripcion = ct_Descripcion.Text;
                if (descripcion.Length == 0)
                    descripcion = "-- Sin Descripción --";

                AlbumFotos.Service1Client servicio = new AlbumFotos.Service1Client();
                servicio.AñadirFoto(foto, nombre, autor, descripcion);

                this.Response.Redirect("~/Default.aspx");
            }
        }
    }
}