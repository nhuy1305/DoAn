using System;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web.UI.WebControls;

namespace HoaTuoiShop
{
    public partial class SiteMaster : System.Web.UI.MasterPage
    {
        string connStr = System.Configuration.ConfigurationManager.ConnectionStrings["HoaTuoiShop"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string currentPage = System.IO.Path.GetFileName(Request.Path).ToLower();

                switch (currentPage)
                {
                    case "default.aspx":
                        Home.CssClass += " active";
                        break;
                    case "productlist.aspx":
                        ProductList.CssClass += " active";
                        break;
                }
            }
            UpdateCartCount();

            // 👉 Phân quyền hiển thị menu
            if (Session["Role"] != null)
            {
                string role = Session["Role"].ToString();

                if (role == "Admin")
                {
                    phAdminMenu.Visible = true;   // Hiện menu quản lý sản phẩm
                    lnkLogin.Visible = false;
                    lnkLogout.Visible = false;

                    userLinks.InnerHtml =
                        $"<a href='QuanLy.aspx' class='user-link'><i class='fa fa-cog'></i> Quản lý</a>" +
                        $" <a href='Logout.aspx' class='user-link'><i class='fa fa-sign-out-alt'></i> Đăng xuất</a>";
                }
                else if (role == "User")
                {
                    phAdminMenu.Visible = false;  // Ẩn menu admin
                    lnkLogin.Visible = false;
                    lnkLogout.Visible = false;

                    userLinks.InnerHtml =
                        $"<a href='TaiKhoan.aspx' class='user-link'><i class='fa fa-user'></i> Xin chào {Session["User"]}</a>" +
                        $" <a href='Logout.aspx' class='user-link'><i class='fa fa-sign-out-alt'></i> Đăng xuất</a>";
                }
            }
            else
            {
                // Chưa đăng nhập thì hiện Đăng nhập/Đăng ký
                phAdminMenu.Visible = false;
                lnkLogin.Visible = true;
                lnkLogout.Visible = true;

                userLinks.InnerHtml = "";
            }
        }
      



        protected void btnSearch_Click(object sender, EventArgs e)
        {
            string keyword = txtSearch.Text.Trim();
            string category = ddlCategory.SelectedValue;

            // trang Search.aspx 
            Response.Redirect($"Search.aspx?q={Server.UrlEncode(keyword)}&cat={category}");
        }

        protected int GetCartCount()
        {
            if (Session["Cart"] == null) return 0;
            DataTable cartTable = (DataTable)Session["Cart"];
            return cartTable.AsEnumerable().Sum(r => r.Field<   int>("SoLuong"));
        }

        protected void UpdateCartCount()
        {
            int count = 0;

            if (Session["Cart"] is DataTable cartTable)
            {
                count = cartTable.AsEnumerable().Sum(r => r.Field<int>("SoLuong"));
            }

            lblCartCount.Text = count.ToString();
        }   
        protected void AddToCart_Command(object sender, CommandEventArgs e)
        {
            int maSP = Convert.ToInt32(e.CommandArgument);

            if (Session["Cart"] == null)
            {
                DataTable cart = new DataTable();
                cart.Columns.Add("MaSP", typeof(int));
                cart.Columns.Add("SoLuong", typeof(int));
                Session["Cart"] = cart;
            }

            DataTable cartTable = (DataTable)Session["Cart"];
            DataRow existingRow = cartTable.Select("MaSP=" + maSP).FirstOrDefault();

            if (existingRow != null)
                existingRow["SoLuong"] = Convert.ToInt32(existingRow["SoLuong"]) + 1;
            else
            {
                DataRow newRow = cartTable.NewRow();
                newRow["MaSP"] = maSP;
                newRow["SoLuong"] = 1;
                cartTable.Rows.Add(newRow);
            }

            Session["Cart"] = cartTable;
            Response.Write("<script>alert('Đã thêm sản phẩm vào giỏ hàng!');</script>");
        }
    }
}
