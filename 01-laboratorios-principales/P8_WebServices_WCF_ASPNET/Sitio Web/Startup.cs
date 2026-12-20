using Microsoft.Owin;
using Owin;
using Sitio_Web.Models;
using static Sitio_Web.Models.ApplicationDbContext;

[assembly: OwinStartupAttribute(typeof(Sitio_Web.Startup))]
namespace Sitio_Web
{
    public partial class Startup
    {
        public void Configuration(IAppBuilder app)
        {
            ConfigureAuth(app);

            // Crear el rol "Administradores" si no existe.
            ApplicationRole rolAdmin = null;
            if (!ApplicationRole.FindRole("Administradores"))
                rolAdmin = ApplicationRole.CreateRole("Administradores");

            // Crear el usuario admin y añadirlo al rol "Administradores".
            var user = ApplicationUser.CreateUser("admin@uah.es", "admin.p8");
            if (user != null && rolAdmin != null)
            {
                user.AddUserToRole(rolAdmin);
            }
        }
    }
}