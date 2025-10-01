using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace HoaTuoiShop
{
    public partial class Checkout : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["HoaTuoiShop"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Nếu chưa đăng nhập thì về Login
                if (Session["UserID"] == null)
                {
                    Response.Redirect("~/Login.aspx");
                    return;
                }

                LoadThanhToan();
                LoadCart();
            }
        }

        // ==================== Load danh sách thanh toán ====================
        private void LoadThanhToan()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string sql;

                    if (Session["Role"] != null && Session["Role"].ToString() == "Admin")
                    {
                        // ✅ Admin xem tất cả
                        sql = @"SELECT TOP 1000 MaTT, MaDH, PhuongThuc, SoTien, NgayThanhToan, TrangThai
                                FROM ThanhToan
                                ORDER BY NgayThanhToan DESC";
                    }
                    else
                    {
                        // ✅ User chỉ xem đơn hàng của chính mình
                        sql = @"SELECT TOP 1000 tt.MaTT, tt.MaDH, tt.PhuongThuc, tt.SoTien, tt.NgayThanhToan, tt.TrangThai
                                FROM ThanhToan tt
                                INNER JOIN DonHang dh ON tt.MaDH = dh.MaDH
                                WHERE dh.MaND = @MaND
                                ORDER BY tt.NgayThanhToan DESC";
                    }

                    SqlDataAdapter da = new SqlDataAdapter(sql, conn);

                    if (Session["Role"] == null || Session["Role"].ToString() == "User")
                    {
                        da.SelectCommand.Parameters.AddWithValue("@MaND", Session["UserID"]);
                    }

                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    gvThanhToan.DataSource = dt;
                    gvThanhToan.DataBind();
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Lỗi LoadThanhToan: " + ex.Message + "');</script>");
            }
        }

        // ==================== Load giỏ hàng từ Session ====================
        private void LoadCart()
        {
            DataTable cart = Session["Cart"] as DataTable;
            if (cart == null || cart.Rows.Count == 0)
            {
                rptCart.DataSource = null;
                rptCart.DataBind();
                lblTotal.Text = "0 đ";
                return;
            }

            if (!cart.Columns.Contains("GiaBan"))
                cart.Columns.Add("GiaBan", typeof(decimal));
            if (!cart.Columns.Contains("ThanhTien"))
                cart.Columns.Add("ThanhTien", typeof(decimal));

            decimal tong = 0;
            foreach (DataRow row in cart.Rows)
            {
                decimal giaBan = SafeDecimal(row["GiaBan"]);
                int soLuong = SafeInt(row["SoLuong"]);
                decimal thanhTien = giaBan * soLuong;
                row["ThanhTien"] = thanhTien;
                tong += thanhTien;
            }

            rptCart.DataSource = cart;
            rptCart.DataBind();

            lblTotal.Text = string.Format("{0:N0} đ", tong);
        }

        // ==================== Xác nhận thanh toán ====================
        protected void btnThanhToan_Click(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            // ✅ Kiểm tra thông tin nhập
            if (string.IsNullOrWhiteSpace(txtHoTen.Text))
            {
                Response.Write("<script>alert('Vui lòng nhập họ tên!');</script>");
                return;
            }

            if (string.IsNullOrWhiteSpace(txtSDT.Text))
            {
                Response.Write("<script>alert('Vui lòng nhập số điện thoại!');</script>");
                return;
            }

            if (string.IsNullOrWhiteSpace(txtDiaChi.Text))
            {
                Response.Write("<script>alert('Vui lòng nhập địa chỉ!');</script>");
                return;
            }

            if (string.IsNullOrEmpty(rblPhuongThuc.SelectedValue))
            {
                Response.Write("<script>alert('Vui lòng chọn phương thức thanh toán!');</script>");
                return;
            }

            if (string.IsNullOrEmpty(rblPhuongThuc.SelectedValue))
            {
                Response.Write("<script>alert('Vui lòng chọn phương thức thanh toán!');</script>");
                return;
            }

            DataTable cart = Session["Cart"] as DataTable;
            if (cart == null || cart.Rows.Count == 0)
            {
                Response.Write("<script>alert('Giỏ hàng trống!');</script>");
                return;
            }

            decimal tongTien = 0;
            foreach (DataRow row in cart.Rows)
                tongTien += Convert.ToDecimal(row["ThanhTien"]);

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                SqlTransaction tran = conn.BeginTransaction();

                try
                {
                    // 1. Thêm đơn hàng
                    string sqlDonHang = @"
                        INSERT INTO DonHang (MaND, NgayDat, TongTien, TrangThai, DiaChiGiao)
                        VALUES (@MaND, @NgayDat, @TongTien, @TrangThai, @DiaChiGiao);
                        SELECT SCOPE_IDENTITY();";

                    SqlCommand cmdDH = new SqlCommand(sqlDonHang, conn, tran);
                    cmdDH.Parameters.AddWithValue("@MaND", Session["UserID"]);
                    cmdDH.Parameters.AddWithValue("@NgayDat", DateTime.Now);
                    cmdDH.Parameters.AddWithValue("@TongTien", tongTien);
                    cmdDH.Parameters.AddWithValue("@TrangThai", "Đang xử lý");
                    cmdDH.Parameters.AddWithValue("@DiaChiGiao", txtDiaChi.Text.Trim());

                    int maDH = Convert.ToInt32(cmdDH.ExecuteScalar());

                    // 2. Thêm chi tiết đơn hàng
                    foreach (DataRow row in cart.Rows)
                    {
                        string sqlCT = @"INSERT INTO ChiTietDonHang (MaDH, MaSP, SoLuong, GiaBan)
                                         VALUES (@MaDH, @MaSP, @SoLuong, @GiaBan)";
                        SqlCommand cmdCT = new SqlCommand(sqlCT, conn, tran);
                        cmdCT.Parameters.AddWithValue("@MaDH", maDH);
                        cmdCT.Parameters.AddWithValue("@MaSP", row["MaSP"]);
                        cmdCT.Parameters.AddWithValue("@SoLuong", row["SoLuong"]);
                        cmdCT.Parameters.AddWithValue("@GiaBan", row["GiaBan"]);
                        cmdCT.ExecuteNonQuery();

                        // ✅ Trừ số lượng tồn
                        SqlCommand cmdUpdateStock = new SqlCommand(
                            "UPDATE SanPham SET SoLuongTon = SoLuongTon - @SL WHERE MaSP=@MaSP", conn, tran);
                        cmdUpdateStock.Parameters.AddWithValue("@SL", row["SoLuong"]);
                        cmdUpdateStock.Parameters.AddWithValue("@MaSP", row["MaSP"]);
                        cmdUpdateStock.ExecuteNonQuery();
                    }

                    // 3. Thêm thanh toán
                    string sqlTT = @"
                        INSERT INTO ThanhToan (MaDH, PhuongThuc, SoTien, NgayThanhToan, TrangThai)
                        VALUES (@MaDH, @PhuongThuc, @SoTien, @Ngay, @TrangThai)";
                    SqlCommand cmdTT = new SqlCommand(sqlTT, conn, tran);
                    cmdTT.Parameters.AddWithValue("@MaDH", maDH);
                    cmdTT.Parameters.AddWithValue("@PhuongThuc", rblPhuongThuc.SelectedValue);
                    cmdTT.Parameters.AddWithValue("@SoTien", tongTien);
                    cmdTT.Parameters.AddWithValue("@Ngay", DateTime.Now);
                    cmdTT.Parameters.AddWithValue("@TrangThai", "Đã thanh toán");
                    cmdTT.ExecuteNonQuery();

                    tran.Commit();
                }
                catch
                {
                    tran.Rollback();
                    throw;
                }
            }

            // Xóa giỏ hàng
            Session["Cart"] = null;
            LoadCart();
            LoadThanhToan();
            Response.Write("<script>alert('Thanh toán thành công!');</script>");
        }

        // ==================== Hàm ép kiểu an toàn ====================
        private decimal SafeDecimal(object value)
        {
            if (value == null || value == DBNull.Value) return 0;
            return decimal.TryParse(value.ToString(), out decimal result) ? result : 0;
        }

        private int SafeInt(object value)
        {
            if (value == null || value == DBNull.Value) return 0;
            return int.TryParse(value.ToString(), out int result) ? result : 0;
        }
    }
}
