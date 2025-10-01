<%@ Page Title="Giới thiệu" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="About.aspx.cs" Inherits="HoaTuoiShop.About" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        .about-container {
            max-width: 900px;
            margin: 50px auto;
            line-height: 1.8;
            font-family: 'Segoe UI', Tahoma, sans-serif;
            color: #333;
        }

        .about-container h2 {
            text-align: center;
            font-size: 2rem;
            margin-bottom: 25px;
            color: #d63384;
            position: relative;
        }

        .about-container h2::after {
            content: "";
            width: 60px;
            height: 3px;
            background: #d63384;
            display: block;
            margin: 10px auto 0;
            border-radius: 3px;
        }

        .section-card {
            background: #fff;
            border: 1px solid #e5e5e5;
            border-left: 5px solid #d63384; /* viền nhấn */
            border-radius: 10px;
            padding: 20px 25px;
            margin-bottom: 25px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .section-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.12);
        }

        .about-container h4 {
            margin-bottom: 15px;
            color: #198754;
        }

        .about-container ul {
            list-style: none;
            padding-left: 0;
        }

        .about-container ul li {
            padding: 8px 0;
            padding-left: 28px;
            position: relative;
        }

        .about-container ul li::before {
            content: "✔";
            position: absolute;
            left: 0;
            color: #198754;
            font-weight: bold;
        }

        /* fade-in */
        .fade-in {
            opacity: 0;
            transform: translateY(20px);
            transition: all 0.8s ease;
        }
        .fade-in.visible {
            opacity: 1;
            transform: translateY(0);
        }
    </style>

    <div class="about-container">
        <h2 class="fade-in">Giới thiệu về <span style="color:#d63384;">Hoa Tươi Shop Huyền Anh</span></h2>

        <div class="section-card fade-in">
            <p>
                Trong cuộc sống, hoa tươi không chỉ đơn thuần là món quà thiên nhiên ban tặng,
                mà còn là cầu nối để con người gửi gắm tình cảm, niềm vui, lời chúc hay cả sự sẻ chia chân thành.
                Hiểu được giá trị ấy, <strong>Hoa Tươi Shop Huyền Anh</strong> ra đời với mong muốn mang đến
                cho khách hàng những sản phẩm hoa tươi đẹp nhất, ý nghĩa nhất và trọn vẹn nhất trong từng khoảnh khắc.
            </p>
        </div>

        <div class="section-card fade-in">
            <h4>🌸 Sản phẩm & dịch vụ</h4>
            <ul>
                <li>Hoa sinh nhật, kỷ niệm, lễ tết</li>
                <li>Hoa khai trương, chúc mừng thành công</li>
                <li>Hoa cưới, trang trí sự kiện</li>
                <li>Hoa chia buồn, vòng hoa viếng</li>
                <li>Thiết kế hoa theo yêu cầu riêng</li>
            </ul>
        </div>

        <div class="section-card fade-in">
            <h4>🌟 Cam kết</h4>
            <ul>
                <li>Hoa tươi mới, nhập từ vườn mỗi ngày</li>
                <li>Thiết kế tinh tế, sang trọng</li>
                <li>Giao hàng nhanh chóng, đúng hẹn</li>
                <li>Giá cả hợp lý, nhiều lựa chọn</li>
                <li>Dịch vụ tư vấn tận tâm</li>
            </ul>
        </div>

        <div class="section-card fade-in">
            <h4>💖 Sứ mệnh</h4>
            <p>
                Hơn cả một cửa hàng hoa, <strong>Huyền Anh</strong> muốn trở thành người bạn đồng hành trong
                những khoảnh khắc quan trọng của bạn. Mỗi sản phẩm là một thông điệp yêu thương,
                thay bạn gửi đi sự chân thành, niềm vui hay lời cảm ơn đến những người thân yêu.
            </p>
        </div>

        <div class="section-card fade-in">
            <h5> <i class='bx bxs-phone-call bx-tada' ></i> Thông tin liên hệ</h5>
            <p><strong>Địa chỉ:</strong> 154A Hà Huy Giáp, P.Thạnh Lộc, Q.12, TP. HCM</p>
            <p><strong>Hotline:</strong> 0363.230.631 </p>
            <p><strong>Email:</strong> vohuyenanh2005@gmail.com </p>
            <p><strong>Giờ làm việc:</strong> 6h00 - 17h00 (cả tuần)</p>
        </div>
    </div>

    <script>
        document.addEventListener("scroll", function () {
            document.querySelectorAll(".fade-in").forEach(function (el) {
                let rect = el.getBoundingClientRect();
                if (rect.top < window.innerHeight - 100) {
                    el.classList.add("visible");
                }
            });
        });
    </script>
</asp:Content>
