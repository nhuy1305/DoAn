using System;
using System.Configuration;
using System.Data.SqlClient;

namespace HoaTuoiShop.Views.SanPham
{
    public partial class ProductDetail : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["id"] != null)
                {
                    int productId;
                    if (int.TryParse(Request.QueryString["id"], out productId))
                    {
                        LoadProduct(productId);
                    }
                    else
                    {
                        Response.Redirect("~/Default.aspx");
                    }
                }
                else
                {
                    Response.Redirect("~/Default.aspx");
                }
            }
        }

        private void LoadProduct(int id)
        {
            string connStr = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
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
                    lblTenSP.InnerText = dr["TenSP"].ToString();
                    lblGiaGoc.InnerText = string.Format("{0:N0}đ", dr["GiaGoc"]);
                    lblGiaKM.InnerText = string.Format("{0:N0}đ", dr["GiaKhuyenMai"]);
                    lblLoaiHoa.InnerText = dr["LoaiHoa"].ToString();
                    lblSoLuong.InnerText = dr["SoLuongTon"].ToString();
                    lblNgayTao.InnerText = Convert.ToDateTime(dr["NgayTao"]).ToString("dd/MM/yyyy");
                    lblMoTa.InnerText = dr["MoTa"].ToString();
                    imgProduct.ImageUrl = ResolveUrl(dr["HinhAnh"].ToString());

                    btnAddToCart.CommandArgument = dr["MaSP"].ToString();
                }
                else
                {
                    Response.Redirect("~/Default.aspx");
                }
                conn.Close();
            }
        }

        protected void btnAddToCart_Click(object sender, EventArgs e)
        {
            int productId = int.Parse(btnAddToCart.CommandArgument);
            // TODO: xử lý thêm giỏ hàng (Session hoặc DB)
            Response.Write("<script>alert('Đã thêm sản phẩm vào giỏ hàng!');</script>");
        }
    }
}
