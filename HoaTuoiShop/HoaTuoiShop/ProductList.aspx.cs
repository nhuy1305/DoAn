using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;
using System.IO;

namespace HoaTuoiShop
{
    public partial class ProductList : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["HoaTuoiShop"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                // Chưa đăng nhập → về trang Login
                Response.Redirect("~/Login.aspx?returnUrl=" + Server.UrlEncode(Request.Url.ToString()));
                return;
            }

            if (Session["Role"] == null || Session["Role"].ToString() != "Admin")
            {
                // Không phải Admin → về trang chủ
                Response.Redirect("~/Default.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadProducts();
            }
        }



        private void LoadProducts()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = @"SELECT sp.MaSP, sp.TenSP, sp.GiaGoc, sp.GiaKhuyenMai, sp.HinhAnh, 
                                      sp.MoTa, sp.SoLuongTon, sp.LoaiHoa
                               FROM SanPham sp
                               ORDER BY sp.NgayTao DESC";
                SqlDataAdapter da = new SqlDataAdapter(sql, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvProducts.DataSource = dt;
                gvProducts.DataBind();
            }
        }

        private string SaveImage(FileUpload fu)
        {
            if (fu.HasFile)
            {
                string folder = Server.MapPath("~/Uploads/");
                if (!Directory.Exists(folder))
                    Directory.CreateDirectory(folder);

                string fileName = DateTime.Now.Ticks + "_" + Path.GetFileName(fu.FileName);
                string filePath = Path.Combine(folder, fileName);
                fu.SaveAs(filePath);

                return "~/Uploads/" + fileName;
            }
            return null;
        }

        // ====== Thêm sản phẩm ======
        protected void btnAddProduct_Click(object sender, EventArgs e)
        {
            string tenSP = txtTenSP_New.Text.Trim();
            decimal giaGoc = Convert.ToDecimal(txtGiaGoc_New.Text);
            string giaKMText = txtGiaKM_New.Text.Trim();
            decimal? giaKM = string.IsNullOrEmpty(giaKMText) ? (decimal?)null : Convert.ToDecimal(giaKMText);
            int soLuong = Convert.ToInt32(txtSoLuong_New.Text);
            string loaiHoa = ddlLoaiHoa_New.SelectedValue;
            string moTa = txtMoTa_New.Text.Trim();

            string hinhAnh = SaveImage(fuHinhAnh_New) ?? "~/Uploads/no-image.png";

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = @"INSERT INTO SanPham (TenSP, GiaGoc, GiaKhuyenMai, HinhAnh, MoTa, SoLuongTon, LoaiHoa, NgayTao)
                               VALUES (@TenSP, @GiaGoc, @GiaKM, @HinhAnh, @MoTa, @SoLuongTon, @LoaiHoa, GETDATE())";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@TenSP", tenSP);
                cmd.Parameters.AddWithValue("@GiaGoc", giaGoc);
                cmd.Parameters.AddWithValue("@GiaKM", (object)giaKM ?? DBNull.Value);
                cmd.Parameters.AddWithValue("@HinhAnh", hinhAnh);
                cmd.Parameters.AddWithValue("@MoTa", moTa);
                cmd.Parameters.AddWithValue("@SoLuongTon", soLuong);
                cmd.Parameters.AddWithValue("@LoaiHoa", loaiHoa);

                conn.Open();
                cmd.ExecuteNonQuery();
            }

            txtTenSP_New.Text = txtGiaGoc_New.Text = txtGiaKM_New.Text = "";
            txtSoLuong_New.Text = txtMoTa_New.Text = "";

            LoadProducts();
        }

        // ====== Sửa sản phẩm ======
        protected void gvProducts_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvProducts.EditIndex = e.NewEditIndex;
            LoadProducts();
        }

        protected void gvProducts_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvProducts.EditIndex = -1;
            LoadProducts();
        }

        protected void gvProducts_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int id = Convert.ToInt32(gvProducts.DataKeys[e.RowIndex].Value);
            GridViewRow row = gvProducts.Rows[e.RowIndex];

            string tenSP = (row.FindControl("txtTenSP") as TextBox).Text;
            decimal giaGoc = Convert.ToDecimal((row.FindControl("txtGiaGoc") as TextBox).Text);
            string giaKMText = (row.FindControl("txtGiaKM") as TextBox).Text;
            decimal? giaKM = string.IsNullOrEmpty(giaKMText) ? (decimal?)null : Convert.ToDecimal(giaKMText);
            string moTa = (row.FindControl("txtMoTa") as TextBox).Text;
            int soLuong = Convert.ToInt32((row.FindControl("txtSoLuong") as TextBox).Text);
            string loaiHoa = (row.FindControl("ddlLoaiHoa") as DropDownList).SelectedValue;

            FileUpload fu = row.FindControl("fuHinhAnh_Edit") as FileUpload;
            HiddenField hfOld = row.FindControl("hfOldImage") as HiddenField;

            string oldImage = hfOld.Value;
            string newImage = SaveImage(fu);

            string hinhAnh = newImage ?? oldImage;

            // nếu có ảnh mới thì xóa ảnh cũ
            if (newImage != null && !string.IsNullOrEmpty(oldImage) && oldImage != "~/Uploads/no-image.png")
            {
                string oldPath = Server.MapPath(oldImage);
                if (File.Exists(oldPath)) File.Delete(oldPath);
            }

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = @"UPDATE SanPham 
                               SET TenSP=@TenSP, GiaGoc=@GiaGoc, GiaKhuyenMai=@GiaKM, 
                                   HinhAnh=@HinhAnh, MoTa=@MoTa, SoLuongTon=@SoLuongTon, LoaiHoa=@LoaiHoa
                               WHERE MaSP=@id";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@TenSP", tenSP);
                cmd.Parameters.AddWithValue("@GiaGoc", giaGoc);
                cmd.Parameters.AddWithValue("@GiaKM", (object)giaKM ?? DBNull.Value);
                cmd.Parameters.AddWithValue("@HinhAnh", hinhAnh);
                cmd.Parameters.AddWithValue("@MoTa", moTa);
                cmd.Parameters.AddWithValue("@SoLuongTon", soLuong);
                cmd.Parameters.AddWithValue("@LoaiHoa", loaiHoa);
                cmd.Parameters.AddWithValue("@id", id);

                conn.Open();
                cmd.ExecuteNonQuery();
            }

            gvProducts.EditIndex = -1;
            LoadProducts();
        }

        // ====== Xoá sản phẩm ======
        protected void gvProducts_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int id = Convert.ToInt32(gvProducts.DataKeys[e.RowIndex].Value);

            string oldImage = null;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                SqlCommand cmdImg = new SqlCommand("SELECT HinhAnh FROM SanPham WHERE MaSP=@id", conn);
                cmdImg.Parameters.AddWithValue("@id", id);
                conn.Open();
                object result = cmdImg.ExecuteScalar();
                if (result != null) oldImage = result.ToString();
                conn.Close();
            }

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "DELETE FROM SanPham WHERE MaSP=@id";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@id", id);

                conn.Open();
                cmd.ExecuteNonQuery();
            }

            if (!string.IsNullOrEmpty(oldImage) && oldImage != "~/U ploads/no-image.png")
            {
                string oldPath = Server.MapPath(oldImage);
                if (File.Exists(oldPath)) File.Delete(oldPath);
            }

            LoadProducts();
        }
    }
}
