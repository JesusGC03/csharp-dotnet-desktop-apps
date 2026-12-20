using System;

namespace Ejercicio14_Tema8_ComunicPags
{
    public partial class IntroducirDatos : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void Enviar_Click(object sender, EventArgs e)
        {
            string nombre = Request.Params["nombre"] ?? string.Empty;
            Session["NombreUsuario"] = nombre;
            Response.Redirect("Bienvenida.aspx");
        }
    }
}
