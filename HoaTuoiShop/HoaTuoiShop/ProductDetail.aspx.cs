using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;

namespace HoaTuoiShop
{
    public partial class ProductDetail : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["HoaTuoiShop"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["id"] != null && int.TryParse(Request.QueryString["id"], out int productId))
                {
                    LoadProduct(productId);
                }
                else
                {
                    Response.Redirect("~/Default.aspx");
                }
            }
        }

        private void LoadProduct(int id)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = @"SELECT MaSP, TenSP, GiaGoc, GiaKhuyenMai, HinhAnh, LoaiHoa, MoTa, SoLuongTon, NgayTao 
                               FROM SanPham 
                               WHERE MaSP = @id";

                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@id", id);

                conn.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    lblTenSP.Text = dr["TenSP"].ToString();
                    lblGiaGoc.Text = string.Format("{0:N0}đ", dr["GiaGoc"]);

                    lblGiaKM.Text = dr["GiaKhuyenMai"] != DBNull.Value
                        ? string.Format("{0:N0}đ", dr["GiaKhuyenMai"])
                        : string.Empty;

                    lblLoaiHoa.Text = dr["LoaiHoa"].ToString();
                    lblSoLuong.Text = dr["SoLuongTon"].ToString();
                    lblNgayTao.Text = Convert.ToDateTime(dr["NgayTao"]).ToString("dd/MM/yyyy");
                    lblMoTa.Text = dr["MoTa"].ToString();

                    imgProduct.ImageUrl = !string.IsNullOrEmpty(dr["HinhAnh"].ToString())
                        ? Page.ResolveUrl(dr["HinhAnh"].ToString())
                        : "~/img/no-img.jpg";

                    if (Convert.ToInt32(dr["SoLuongTon"]) == 0)
                    {
                        btnAddToCart.Enabled = false;
                        btnAddToCart.Text = "Hết hàng";
                    }
                }
                else
                {
                    Response.Redirect("~/Default.aspx");
                }
                dr.Close();
            }
        }

        protected void btnAddToCart_Click(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            int maND = Convert.ToInt32(Session["UserID"]);

            
            if (!int.TryParse(Request.QueryString["id"], out int productId))
            {
                Response.Redirect("~/Default.aspx");
                return;
            }

            int soLuong = 1;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

                SqlCommand cmd = new SqlCommand(
                    "SELECT TenSP, HinhAnh, ISNULL(GiaKhuyenMai, GiaGoc) AS GiaBan " +
                    "FROM SanPham WHERE MaSP=@MaSP", conn);
                cmd.Parameters.AddWithValue("@MaSP", productId);
                SqlDataReader dr = cmd.ExecuteReader();

                if (!dr.Read()) return;
                string tenSP = dr["TenSP"].ToString();
                string hinhAnh = dr["HinhAnh"].ToString();
                decimal giaBan = Convert.ToDecimal(dr["GiaBan"]);
                dr.Close();

                // Kiểm tra đã có trong giỏ hàng DB chưa
                SqlCommand checkCmd = new SqlCommand(
                    "SELECT MaGH, SoLuong FROM GioHang WHERE MaND=@MaND AND MaSP=@MaSP", conn);
                checkCmd.Parameters.AddWithValue("@MaND", maND);
                checkCmd.Parameters.AddWithValue("@MaSP", productId);

                SqlDataReader checkDr = checkCmd.ExecuteReader();
                if (checkDr.Read())
                {
                    int maGH = Convert.ToInt32(checkDr["MaGH"]);
                    int currentQty = Convert.ToInt32(checkDr["SoLuong"]);
                    checkDr.Close();

                    SqlCommand updateCmd = new SqlCommand(
                        "UPDATE GioHang SET SoLuong=@SoLuong WHERE MaGH=@MaGH", conn);
                    updateCmd.Parameters.AddWithValue("@SoLuong", currentQty + soLuong);
                    updateCmd.Parameters.AddWithValue("@MaGH", maGH);
                    updateCmd.ExecuteNonQuery();
                }
                else
                {
                    checkDr.Close();

                    SqlCommand insertCmd = new SqlCommand(
                        "INSERT INTO GioHang (MaND, MaSP, TenSP, HinhAnh, GiaBan, SoLuong) " +
                        "VALUES (@MaND,@MaSP,@TenSP,@HinhAnh,@GiaBan,@SoLuong)", conn);
                    insertCmd.Parameters.AddWithValue("@MaND", maND);
                    insertCmd.Parameters.AddWithValue("@MaSP", productId);
                    insertCmd.Parameters.AddWithValue("@TenSP", tenSP);
                    insertCmd.Parameters.AddWithValue("@HinhAnh", hinhAnh);
                    insertCmd.Parameters.AddWithValue("@GiaBan", giaBan);
                    insertCmd.Parameters.AddWithValue("@SoLuong", soLuong);
                    insertCmd.ExecuteNonQuery();
                }
            }

            // Cập nhật Session["Cart"]
            DataTable cartTable = Session["Cart"] as DataTable ?? new DataTable();
            if (cartTable.Columns.Count == 0)
            {
                cartTable.Columns.Add("MaSP", typeof(int));
                cartTable.Columns.Add("SoLuong", typeof(int));
            }

            DataRow row = cartTable.Select("MaSP=" + productId).FirstOrDefault();
            if (row != null)
                row["SoLuong"] = Convert.ToInt32(row["SoLuong"]) + soLuong;
            else
            {
                DataRow newRow = cartTable.NewRow();
                newRow["MaSP"] = productId;
                newRow["SoLuong"] = soLuong;
                cartTable.Rows.Add(newRow);
            }
            Session["Cart"] = cartTable;

            // Cập nhật ngay số lượng trên Master
            var master = (SiteMaster)this.Master;
            master.GetType().GetMethod("UpdateCartCount",
                System.Reflection.BindingFlags.NonPublic | System.Reflection.BindingFlags.Instance)
                ?.Invoke(master, null);

            // Thông báo
            ClientScript.RegisterStartupScript(this.GetType(),
                "alert", "alert('Đã thêm sản phẩm vào giỏ hàng!'); window.location='Cart.aspx';", true);
        }

        protected void btnBuyNow_Click(object sender, EventArgs e)
        {
            if (Session["MaND"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            int maND = Convert.ToInt32(Session["MaND"]);
            if (!int.TryParse(Request.QueryString["id"], out int productId))
            {
                Response.Redirect("~/Default.aspx");
                return;
            }

            int soLuong = 1; // mua ngay 1 sản phẩm

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

                // Lấy thông tin sản phẩm
                SqlCommand cmd = new SqlCommand(
                    "SELECT TenSP, HinhAnh, ISNULL(GiaKhuyenMai, GiaGoc) AS GiaBan, SoLuongTon " +
                    "FROM SanPham WHERE MaSP=@MaSP", conn);
                cmd.Parameters.AddWithValue("@MaSP", productId);
                SqlDataReader dr = cmd.ExecuteReader();

                if (!dr.Read()) return;

                string tenSP = dr["TenSP"].ToString();
                string hinhAnh = dr["HinhAnh"].ToString();
                decimal giaBan = Convert.ToDecimal(dr["GiaBan"]);
                int soLuongTon = Convert.ToInt32(dr["SoLuongTon"]);
                dr.Close();

                if (soLuongTon <= 0)
                {
                    ClientScript.RegisterStartupScript(this.GetType(),
                        "alert", "alert('Sản phẩm đã hết hàng!');", true);
                    return;
                }

                // Trừ số lượng tồn
                SqlCommand updateStockCmd = new SqlCommand(
                    "UPDATE SanPham SET SoLuongTon = SoLuongTon - @SoLuong WHERE MaSP=@MaSP", conn);
                updateStockCmd.Parameters.AddWithValue("@SoLuong", soLuong);
                updateStockCmd.Parameters.AddWithValue("@MaSP", productId);
                updateStockCmd.ExecuteNonQuery();

                // Kiểm tra giỏ hàng
                SqlCommand checkCmd = new SqlCommand(
                    "SELECT MaGH, SoLuong FROM GioHang WHERE MaND=@MaND AND MaSP=@MaSP", conn);
                checkCmd.Parameters.AddWithValue("@MaND", maND);
                checkCmd.Parameters.AddWithValue("@MaSP", productId);

                SqlDataReader checkDr = checkCmd.ExecuteReader();
                if (checkDr.Read())
                {
                    int maGH = Convert.ToInt32(checkDr["MaGH"]);
                    int currentQty = Convert.ToInt32(checkDr["SoLuong"]);
                    checkDr.Close();

                    SqlCommand updateCmd = new SqlCommand(
                        "UPDATE GioHang SET SoLuong=@SoLuong WHERE MaGH=@MaGH", conn);
                    updateCmd.Parameters.AddWithValue("@SoLuong", currentQty + soLuong);
                    updateCmd.Parameters.AddWithValue("@MaGH", maGH);
                    updateCmd.ExecuteNonQuery();
                }
                else
                {
                    checkDr.Close();

                    SqlCommand insertCmd = new SqlCommand(
                        "INSERT INTO GioHang (MaND, MaSP, TenSP, HinhAnh, GiaBan, SoLuong) " +
                        "VALUES (@MaND,@MaSP,@TenSP,@HinhAnh,@GiaBan,@SoLuong)", conn);
                    insertCmd.Parameters.AddWithValue("@MaND", maND);
                    insertCmd.Parameters.AddWithValue("@MaSP", productId);
                    insertCmd.Parameters.AddWithValue("@TenSP", tenSP);
                    insertCmd.Parameters.AddWithValue("@HinhAnh", hinhAnh);
                    insertCmd.Parameters.AddWithValue("@GiaBan", giaBan);
                    insertCmd.Parameters.AddWithValue("@SoLuong", soLuong);
                    insertCmd.ExecuteNonQuery();
                }
            }

            // Cập nhật Session giỏ hàng
            DataTable cartTable = Session["Cart"] as DataTable ?? new DataTable();
            if (cartTable.Columns.Count == 0)
            {
                cartTable.Columns.Add("MaSP", typeof(int));
                cartTable.Columns.Add("SoLuong", typeof(int));
            }

            DataRow row = cartTable.Select("MaSP=" + productId).FirstOrDefault();
            if (row != null)
                row["SoLuong"] = Convert.ToInt32(row["SoLuong"]) + soLuong;
            else
            {
                DataRow newRow = cartTable.NewRow();
                newRow["MaSP"] = productId;
                newRow["SoLuong"] = soLuong;
                cartTable.Rows.Add(newRow);
            }
            Session["Cart"] = cartTable;

            // Chuyển sang Checkout
            Response.Redirect("~/Checkout.aspx");
        }

    }
}
