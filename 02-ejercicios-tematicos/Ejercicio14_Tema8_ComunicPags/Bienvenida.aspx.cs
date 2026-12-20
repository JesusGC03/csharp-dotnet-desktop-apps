using System;

namespace Ejercicio14_Tema8_ComunicPags
{
    public partial class Bienvenida : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string nombre = Session["NombreUsuario"] as string;
                if (!string.IsNullOrWhiteSpace(nombre))
                {
                    lblBienvenida.Text = "Bienvenido/a " + Server.HtmlEncode(nombre);
                }
                else
                {
                    lblBienvenida.Text = "Bienvenido/a";
                }
            }
        }
    }
}
