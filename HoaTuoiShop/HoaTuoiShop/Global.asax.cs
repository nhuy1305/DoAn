using System;
using System.Web;
using System.Web.Routing;

namespace HoaTuoiShop
{
    public class Global : HttpApplication
    {
        protected void Application_Start(object sender, EventArgs e)
        {
            RegisterRoutes(RouteTable.Routes);
        }

        private void RegisterRoutes(RouteCollection routes)
        {
            // Route /Cart → Cart.aspx
            routes.MapPageRoute("CartRoute", "Cart", "~/Cart.aspx");
        }
    }
}
