using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace HoaTuoiShop
{
    public partial class Category : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int categoryId = Convert.ToInt32(Request.QueryString["id"]);
                LoadProducts(categoryId);
            }
        }

        private void LoadProducts(int categoryId)
        {
            string connStr = ConfigurationManager.ConnectionStrings["FlowerDB"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("SELECT * FROM Products WHERE CategoryID=@id", conn);
                cmd.Parameters.AddWithValue("@id", categoryId);
                conn.Open();
                rptProducts.DataSource = cmd.ExecuteReader();
                rptProducts.DataBind();
            }
        }
    }
}