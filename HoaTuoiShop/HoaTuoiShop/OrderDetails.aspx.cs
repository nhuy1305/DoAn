using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace HoaTuoiShop
{
    public partial class OrderDetails : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["HoaTuoiShop"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadOrderDetails();
            }
        }

        private void LoadOrderDetails()
        {
            if (Session["UserID"] == null)
            {
                lblMessage.Text = "⚠️ Bạn cần đăng nhập để xem chi tiết đơn hàng!";
                rptOrderDetails.Visible = false;
                return;
            }

            string role = Session["Role"] != null ? Session["Role"].ToString() : "User";
            int maND = Convert.ToInt32(Session["UserID"]);
            int maDH;

            if (!int.TryParse(Request.QueryString["MaDH"], out maDH))
            {
                lblMessage.Text = "❌ Mã đơn hàng không hợp lệ!";
                return;
            }

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

                // Nếu không phải admin thì kiểm tra đơn hàng có thuộc về user không
                if (role != "Admin")
                {
                    string sqlCheck = "SELECT COUNT(*) FROM DonHang WHERE MaDH=@MaDH AND MaND=@MaND";
                    using (SqlCommand cmdCheck = new SqlCommand(sqlCheck, conn))
                    {
                        cmdCheck.Parameters.AddWithValue("@MaDH", maDH);
                        cmdCheck.Parameters.AddWithValue("@MaND", maND);
                        int count = (int)cmdCheck.ExecuteScalar();

                        if (count == 0)
                        {
                            lblMessage.Text = "❌ Bạn không có quyền xem đơn hàng này!";
                            rptOrderDetails.Visible = false;
                            return;
                        }
                    }
                }

                // Lấy chi tiết đơn hàng
                string sql = "SELECT MaSP, SoLuong, GiaBan FROM ChiTietDonHang WHERE MaDH=@MaDH";
                using (SqlCommand cmd = new SqlCommand(sql, conn))
                {
                    cmd.Parameters.AddWithValue("@MaDH", maDH);
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    if (dt.Rows.Count > 0)
                    {
                        rptOrderDetails.DataSource = dt;
                        rptOrderDetails.DataBind();
                    }
                    else
                    {
                        lblMessage.Text = "Không có chi tiết nào cho đơn hàng này!";
                    }
                }
            }
        }
    }
}
