using System;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web.UI.WebControls;

namespace HoaTuoiShop
{
    public partial class Cart : System.Web.UI.Page
    {
        string connStr = System.Configuration.ConfigurationManager.ConnectionStrings["HoaTuoiShop"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Kiểm tra đăng nhập
            if (Session["UserID"] == null)
            {
                // Hiện thông báo + chuyển hướng
                Response.Write("<script>alert('Bạn cần đăng nhập để xem giỏ hàng!');window.location='Login.aspx';</script>");
                return;
            }

            if (!IsPostBack)
            {
                LoadCart();
            }
        }


        private void LoadCart()
        {
            if (Session["Cart"] == null) return;

            DataTable cart = (DataTable)Session["Cart"];
            if (cart.Rows.Count == 0)
            {
                lblTotal.Text = "0 đ";
                rptCart.DataSource = null;
                rptCart.DataBind();
                return;
            }

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

                // Lấy danh sách MaSP từ Session
                string ids = string.Join(",", cart.AsEnumerable().Select(r => r["MaSP"]));

                if (string.IsNullOrEmpty(ids)) return;

                string sql = $"SELECT MaSP, TenSP, ISNULL(GiaKhuyenMai, GiaGoc) AS GiaBan, HinhAnh FROM SanPham WHERE MaSP IN ({ids})";

                SqlDataAdapter da = new SqlDataAdapter(sql, conn);
                DataTable dtProducts = new DataTable();
                da.Fill(dtProducts);

                dtProducts.Columns.Add("SoLuong", typeof(int));
                dtProducts.Columns.Add("ThanhTien", typeof(decimal));

                foreach (DataRow row in dtProducts.Rows)
                {
                    int maSP = Convert.ToInt32(row["MaSP"]);
                    DataRow cartRow = cart.Select("MaSP=" + maSP).FirstOrDefault();
                    int soLuong = cartRow != null ? Convert.ToInt32(cartRow["SoLuong"]) : 1;

                    row["SoLuong"] = soLuong;
                    row["ThanhTien"] = soLuong * Convert.ToDecimal(row["GiaBan"]);
                }

                rptCart.DataSource = dtProducts;
                rptCart.DataBind();

                decimal total = dtProducts.AsEnumerable().Sum(r => r.Field<decimal>("ThanhTien"));
                lblTotal.Text = string.Format("{0:N0} đ", total);
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            if (Session["Cart"] == null) return;
            DataTable cart = (DataTable)Session["Cart"];

            foreach (RepeaterItem item in rptCart.Items)
            {
                HiddenField hf = (HiddenField)item.FindControl("hfMaSP");
                TextBox txtQty = (TextBox)item.FindControl("txtQuantity");

                int maSP = Convert.ToInt32(hf.Value);
                int soLuong = 1;
                int.TryParse(txtQty.Text, out soLuong);
                if (soLuong < 1) soLuong = 1;

                DataRow row = cart.Select("MaSP=" + maSP).FirstOrDefault();
                if (row != null)
                    row["SoLuong"] = soLuong;
            }

            Session["Cart"] = cart;
            LoadCart();
        }

        // Xóa một sản phẩm (nếu cần)
        protected void btnDelete_Click(object sender, EventArgs e)
        {
            Button btn = (Button)sender;
            int maSP = Convert.ToInt32(btn.CommandArgument);

            DataTable cart = (DataTable)Session["Cart"];
            DataRow row = cart.Select("MaSP=" + maSP).FirstOrDefault();
            if (row != null)
                cart.Rows.Remove(row);

            Session["Cart"] = cart;
            LoadCart();
        }

        // Xóa tất cả sản phẩm trong giỏ hàng
        protected void btnDeleteAll_Click(object sender, EventArgs e)
        {
            if (Session["Cart"] != null)
            {
                DataTable cart = Session["Cart"] as DataTable;

                if (cart != null && cart.Rows.Count > 0)
                {
                    cart.Clear(); // xóa tất cả dòng
                    Session["Cart"] = cart;
                    LoadCart();
                }
                else
                {
                    Session["Cart"] = new DataTable();
                    lblTotal.Text = "0 đ";
                    rptCart.DataSource = null;
                    rptCart.DataBind();
                }
            }
            else
            {
                Session["Cart"] = new DataTable();
                lblTotal.Text = "0 đ";
                rptCart.DataSource = null;
                rptCart.DataBind();
            }
        }

        protected void btnContinue_Click(object sender, EventArgs e)
        {
            Response.Redirect("ProductList.aspx");
        }

        protected void btnCheckout_Click(object sender, EventArgs e)
        {
            Response.Redirect("Checkout.aspx");
        }
    }
}
