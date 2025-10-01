<%@ Page Title="Tin tức" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="TinTuc.aspx.cs" Inherits="HoaTuoiShop.TinTuc" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        .news-container {
            max-width: 1000px;
            margin: 40px auto;
            font-family: 'Segoe UI', sans-serif;
        }
        .news-title {
            text-align: center;
            font-size: 2rem;
            color: #d63384;
            margin-bottom: 30px;
            position: relative;
        }
        .news-title::after {
            content: "";
            display: block;
            width: 80px;
            height: 3px;
            background: #d63384;
            margin: 10px auto 0;
            border-radius: 3px;
        }
        .news-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 20px;
        }
        .news-card {
            background: #fff;
            border: 1px solid #eee;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
            transition: transform .3s ease, box-shadow .3s ease;
        }
        .news-card:hover {
            transform: translateY(-6px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.12);
        }
        .news-card img {
            width: 100%;
            height: 180px;
            object-fit: cover;
        }
        .news-content {
            padding: 15px;
        }
        .news-content h5 {
            color: #198754;
            margin-bottom: 10px;
        }
        .news-content p {
            font-size: 14px;
            color: #555;
        }
        .news-content a {
            display: inline-block;
            margin-top: 10px;
            color: #d63384;
            text-decoration: none;
            font-weight: bold;
        }
        .news-content a:hover {
            text-decoration: underline;
        }
    </style>

    <div class="news-container">
    <h2 class="news-title"> 📰 Tin tức Hoa Tươi Huyền Anh</h2>
    <div class="news-grid">

        <!-- Bài 1 -->
        <div class="news-card">
            <img src="https://i.pinimg.com/736x/eb/3f/94/eb3f945c3ce10e66cb846cce497141ca.jpg" alt="Ý nghĩa hoa hồng">
            <div class="news-content">
                <h5>Ý nghĩa của hoa hồng trong tình yêu</h5>
                <p>Hoa hồng – biểu tượng bất diệt của tình yêu, niềm tin và sự lãng mạn. Bạn đã biết hết ý nghĩa từng màu hoa hồng chưa?</p>

                <a href="https://hoayeuthuong.com/blog/434440_tai-sao-hoa-hong-duoc-xem-la-bieu-tuong-cua-tinh-yeu">Xem chi tiết</a>

            </div>
        </div>

        <!-- Bài 2 -->
        <div class="news-card">
            <img src="https://tiki.vn/blog/wp-content/uploads/2023/12/cat-tia-hoa-dung-cach-1024x683.jpg" alt="Giữ hoa tươi lâu">
            <div class="news-content">
                <h5>Mẹo giữ hoa tươi lâu hơn</h5>
                <p>Chỉ cần vài bí quyết nhỏ, bạn có thể giữ bó hoa tươi lâu thêm 5-7 ngày. Cùng Huyền Anh tìm hiểu nhé!</p>

                <a href="https://vincom.com.vn/trend/cach-giu-hoa-tuoi-lau-nhat-sieu-de-khong-phai-ai-cung-biet">Xem chi tiết</a>

            </div>
        </div>

        <!-- Bài 3 -->
        <div class="news-card">
            <img src="https://www.blissvn.com/Data/Sites/1/media/flower-design/23032019/xu-huong-su-
                dung-hoa-nhap-khau-de-trang-tri-su-kien-tiec-cuoi4.jpg"  alt="Xu hướng hoa 2025">

            <div class="news-content">
                <h5>Xu hướng hoa trang trí năm 2025</h5>
                <p>Khám phá những xu hướng hoa hiện đại, tinh tế được yêu thích trong năm 2025 cho tiệc cưới, sự kiện và gia đình.</p>

                <a href="https://hoayeuthuong.com/en/blog/434684_xu-huong-cay-canh-noi-that-nam-2025">Xem chi tiết</a>

            </div>

        </div>

        <!-- Bài 4 -->
        <div class="news-card">
            <img src="https://i.pinimg.com/736x/39/3f/ce/393fcef6a55a4c71a1f9570d21df4508.jpg" alt="Hoa lan sang trọng">
            <div class="news-content">
                <h5>Vẻ đẹp sang trọng của hoa lan</h5>
                <p>Hoa lan luôn được xem là nữ hoàng của các loài hoa. Không chỉ đẹp mà còn mang ý nghĩa thịnh vượng và quý phái.</p>

                <a href="https://trangsuc.doji.vn/blogs/blog/hoa-lan?srsltid=AfmBOopC9txi4x0q4d4NV8vKLoOSXJcKRSZlc4PiqtDR8JoqDRFyJx9q">Xem chi tiết</a>
            </div>

        </div>

        <!-- Bài 5 -->
        <div class="news-card">
            <img src="https://i.pinimg.com/736x/e0/2a/47/e02a47925ab33812ca38880ea1216874.jpg"  alt="Hoa cưới 2025">
            <div class="news-content">
                <h5>Gợi ý hoa cưới ấn tượng năm 2025</h5>
                <p>Chọn hoa cưới vừa đẹp vừa hợp phong thủy sẽ giúp ngày trọng đại thêm trọn vẹn. Cùng tham khảo ngay!</p>

                <a href="https://tiff.vn/blog-en/hoa-cuoi-doc-la.html">Xem chi tiết</a>

            </div>
        </div>

        <!-- Bài 6 -->
        <div class="news-card">
            <img src="https://i.pinimg.com/736x/60/9b/e5/609be54144b54f750f140611ac604fc4.jpg" alt="Khuyến mãi hoa tươi">
            <div class="news-content">
                <h5>Khuyến mãi đặc biệt mùa lễ hội</h5>
                <p>Hoa Tươi Huyền Anh mang đến chương trình giảm giá 20% cho khách đặt hoa online dịp lễ Tết này.</p>
                <a href="#">Xem chi tiết</a>
            </div>
        </div>

        <!-- Bài 7 -->
        <div class="news-card">
            <img src="https://i.pinimg.com/736x/de/80/b1/de80b1aa8315a9a5eb44939607ed57bb.jpg" alt="Hoa Tulip mùa xuân">
            <div class="news-content">
                <h5>Sắc đẹp hoa Tulip mùa xuân</h5>
                <p>Hoa Tulip mang trong mình sự thanh lịch, quý phái. Đây là lựa chọn hoàn hảo cho các buổi tiệc sang trọng.</p>

                <a href="https://trangsuc.doji.vn/blogs/blog/hoa-tulip#:~:text=%C4%90%E1%BA%
                    B7c%20%C4%91i%E1%BB%83m%20%26%20ngu%E1%BB%93n%20g%E1%BB%91c%20c%E1%BB%A7a%20hoa%20tulip,-Hoa%20tulip%20thu%E1%BB%99c&text=
                    Lo%C3%A0i%20hoa%20n%C3%A0y%20th%C6%B0%E1%BB%9Dng%20n%E1%BB%9F,tinh%20khi%E1%BA%BFt%20v%C3%A0%20trang%20nh%C3%A3.">Xem chi tiết</a>

            </div>
        </div>

        <!-- Bài 8 -->
        <div class="news-card">
            <img src="https://i.pinimg.com/736x/67/3e/e3/673ee3d639b8bb2069cc8bbb7724bf0d.jpg" alt="Ý nghĩa hoa hướng dương">
            <div class="news-content">
                <h5>Ý nghĩa hoa hướng dương</h5>
                <p>Hướng dương tượng trưng cho sự lạc quan, niềm tin và khát vọng vươn tới tương lai.</p>

                <a href="https://kodo.vn/y-nghia-hoa-huong-duong/">Xem chi tiết</a>

            </div>
        </div>

        <!-- Bài 9 -->
        <div class="news-card">
            <img src="https://i.pinimg.com/736x/91/61/36/916136968dff0672ddde1ab0cb1262f7.jpg" alt="Hoa cẩm tú cầu">
            <div class="news-content">
                <h5>Hoa cẩm tú cầu – Biểu tượng chân thành</h5>
                <p>Mỗi cánh hoa nhỏ bé hợp thành chùm hoa cẩm tú cầu, mang ý nghĩa gắn kết, yêu thương và biết ơn.</p>

                <a href="https://fptshop.com.vn/tin-tuc/danh-gia/y-nghia-hoa-cam-tu-cau-167467">Xem chi tiết</a>

            </div>
        </div>


</asp:Content>
