using System;
using System.Web.UI;
using System.Data.SqlClient;
using System.Configuration;

namespace HoaTuoiShop
{
    public partial class Login : Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["HoaTuoiShop"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string user = txtUser.Text.Trim();
            string pass = txtPass.Text.Trim();

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                string sql = @"
            SELECT MaND, HoTen, Email, VaiTro 
            FROM NguoiDung 
            WHERE (Email=@u OR HoTen=@u) AND MatKhau=@p";

                using (SqlCommand cmd = new SqlCommand(sql, conn))
                {
                    cmd.Parameters.AddWithValue("@u", user);
                    cmd.Parameters.AddWithValue("@p", pass);

                    SqlDataReader reader = cmd.ExecuteReader();
                    if (reader.Read())
                    {
                        Session["UserID"] = reader["MaND"].ToString();
                        Session["User"] = reader["HoTen"].ToString();
                        Session["Role"] = reader["VaiTro"].ToString();
                        Response.Redirect("~/Default.aspx");
                    }
                    else
                    {
                        lblError.Text = "Sai tài khoản hoặc mật khẩu!";
                    }
                }
            }
        }


        protected void btnRegister_Click(object sender, EventArgs e)
        {
            string newUser = txtNewUser.Text.Trim();
            string newEmail = txtNewEmail.Text.Trim();
            string newPass = txtNewPass.Text.Trim();

            if (!string.IsNullOrEmpty(newUser) && !string.IsNullOrEmpty(newPass))
            {
                // 👉 Thêm vào DB
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string sql = @"INSERT INTO NguoiDung (HoTen, Email, MatKhau, VaiTro, NgayTao)
                                   VALUES (@HoTen, @Email, @MatKhau, 'User', GETDATE())";
                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.Parameters.AddWithValue("@HoTen", newUser);
                    cmd.Parameters.AddWithValue("@Email", newEmail);
                    cmd.Parameters.AddWithValue("@MatKhau", newPass);

                    conn.Open();
                    cmd.ExecuteNonQuery();
                }

                // 👉 Sau khi đăng ký thì login luôn
                Session["User"] = newUser;
                Session["Role"] = "User";
                Response.Redirect("~/Default.aspx");
            }
            else
            {
                lblError.Text = "Vui lòng nhập đầy đủ thông tin!";
            }
        }
    }
}
