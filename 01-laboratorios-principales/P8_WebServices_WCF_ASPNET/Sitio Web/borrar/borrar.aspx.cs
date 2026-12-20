using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;

namespace Sitio_Web
{
    public partial class borrar : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void bt_Borrar_Click(object sender, EventArgs e)
        {
            if (ls_Nombres.SelectedIndex >= 0)
            {
                string sRutaSitioWeb = Server.MapPath("~/");

                // Borramos la imagen de la carpeta fotos
                string rutaArchivo = sRutaSitioWeb + ls_Nombres.SelectedValue;
                if (File.Exists(rutaArchivo))
                {
                    File.Delete(rutaArchivo);
                }

                // Borramos de la BD usando el servicio web
                AlbumFotos.Service1Client servicio = new AlbumFotos.Service1Client();
                servicio.BorrarFoto(ls_Nombres.SelectedValue);

                this.Response.Redirect("~/Default.aspx");
            }
        }

        protected void ls_Nombres_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ls_Nombres.SelectedIndex >= 0)
            {
                img_Foto.ImageUrl = "~/" + ls_Nombres.SelectedValue;
                img_Foto.Visible = true;
            }
        }
    }
}