using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web.UI.WebControls;

namespace HoaTuoiShop
{
    public partial class _Default : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["HoaTuoiShop"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadProducts();
            }
        }

        private void LoadProducts()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = @"SELECT MaSP, TenSP, HinhAnh, GiaGoc, GiaKhuyenMai 
                               FROM SanPham";
                SqlDataAdapter da = new SqlDataAdapter(sql, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptProducts.DataSource = dt;
                rptProducts.DataBind();
            }
        }

        protected void AddToCart_Command(object sender, CommandEventArgs e)
        {
            // 👉 Kiểm tra đăng nhập
            if (Session["User"] == null || Session["Role"] == null)
            {
                Response.Write("<script>alert('Bạn cần đăng nhập để thêm sản phẩm vào giỏ hàng!');</script>");
                // Nếu muốn chuyển hướng sang Login thay vì chỉ alert:
                Response.Redirect("Login.aspx");
                return;
            }

            int maSP = Convert.ToInt32(e.CommandArgument);

            // Tạo giỏ hàng nếu chưa có
            if (Session["Cart"] == null)
            {
                DataTable cart = new DataTable();
                cart.Columns.Add("MaSP", typeof(int));
                cart.Columns.Add("TenSP", typeof(string));
                cart.Columns.Add("HinhAnh", typeof(string));
                cart.Columns.Add("SoLuong", typeof(int));
                cart.Columns.Add("GiaBan", typeof(decimal));
                Session["Cart"] = cart;
            }

            DataTable cartTable = (DataTable)Session["Cart"];

            string sql = "SELECT TenSP, HinhAnh, ISNULL(GiaKhuyenMai, GiaGoc) AS GiaBan FROM SanPham WHERE MaSP=@MaSP";
            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand(sql, conn))
            {
                cmd.Parameters.AddWithValue("@MaSP", maSP);
                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                if (reader.Read())
                {
                    string tenSP = reader["TenSP"].ToString();
                    string hinhAnh = reader["HinhAnh"].ToString();
                    decimal giaBan = Convert.ToDecimal(reader["GiaBan"]);

                    DataRow existingRow = cartTable.Select("MaSP=" + maSP).FirstOrDefault();
                    if (existingRow != null)
                    {
                        existingRow["SoLuong"] = Convert.ToInt32(existingRow["SoLuong"]) + 1;
                    }
                    else
                    {
                        DataRow newRow = cartTable.NewRow();
                        newRow["MaSP"] = maSP;
                        newRow["TenSP"] = tenSP;
                        newRow["HinhAnh"] = hinhAnh;
                        newRow["SoLuong"] = 1;
                        newRow["GiaBan"] = giaBan;
                        cartTable.Rows.Add(newRow);
                    }
                }
            }

            Session["Cart"] = cartTable;

            // Báo đã thêm thành công
            Response.Write("<script>alert('Đã thêm sản phẩm vào giỏ hàng!');</script>");
        }

    }
}
