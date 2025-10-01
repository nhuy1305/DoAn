<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" 
    CodeBehind="ProductDetail.aspx.cs" Inherits="HoaTuoiShop.ProductDetail" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container my-5">
        <div class="row g-4 align-items-start">

            <!-- Ảnh sản phẩm -->
            <div class="col-md-5">
                <div class="bg-white p-3 rounded shadow-sm">
                    <asp:Image ID="imgProduct" runat="server" CssClass="img-fluid rounded w-100" />
                </div>
            </div>

            <!-- Thông tin sản phẩm -->
            <div class="col-md-7">
                <div class="bg-white p-4 rounded shadow-sm">

                    <!-- Tên sản phẩm -->
                    <h2 class="fw-bold text-uppercase mb-3 text-success">
                        <asp:Label ID="lblTenSP" runat="server"></asp:Label>
                    </h2>

                    <!-- Giá -->
                    <p class="mb-4">
                        <span class="text-muted small me-2">
                            <del><asp:Label ID="lblGiaGoc" runat="server" /></del>
                        </span>
                        <span class="text-danger fw-bold fs-3">
                            <asp:Label ID="lblGiaKM" runat="server" />
                        </span>
                    </p>

                    <!-- Mô tả chi tiết -->
                    <div class="mb-4">
                        <h5 class="fw-bold mb-2">Chi tiết sản phẩm</h5>
                        <asp:Label ID="lblMoTa" runat="server" CssClass="d-block text-muted"></asp:Label>
                    </div>

                    <!-- Thông tin thêm -->
                    <ul class="list-unstyled mb-4 text-muted">
                        <li><strong>Loại hoa:</strong> <asp:Label ID="lblLoaiHoa" runat="server" /></li>
                        <li><strong>Số lượng còn lại:</strong> <asp:Label ID="lblSoLuong" runat="server" /></li>
                        <li><strong>Ngày tạo:</strong> <asp:Label ID="lblNgayTao" runat="server" /></li>
                    </ul>

                    <!-- Cam kết dịch vụ -->
                    <ul class="list-unstyled mb-4">
                        <li class="text-success mb-1">✔ Giao hoa hoả tốc trong vòng 30-60 phút</li>
                        <li class="text-success mb-1">✔ Gửi hình trước và sau khi giao</li>
                        <li class="text-success mb-1">✔ Miễn phí giao hoa nội thành</li>
                        <li class="text-success mb-1">✔ Miễn phí thiệp, banner trị giá 50.000đ</li>
                        <li class="text-success mb-1">✔ Hoàn tiền 100% nếu khách hàng không hài lòng</li>
                    </ul>

                    <!-- Nút thao tác -->
                    <div class="d-flex flex-wrap gap-2 mb-4">
                        <asp:Button ID="btnAddToCart" runat="server" Text="🛒 Thêm vào giỏ hàng"
                            CssClass="btn btn-success px-4 fw-bold"
                            OnClick="btnAddToCart_Click" />

                        <asp:Button ID="btnBuyNow" runat="server" Text="⚡ Đặt mua ngay" 
    CssClass="btn btn-danger px-4 fw-bold" 
    OnClick="btnBuyNow_Click" />


                        <a href="tel:0363230631" class="btn btn-outline-success px-4 fw-bold">
                            <i class='bx bxs-phone-call bx-tada' ></i>  0363.230.631
                        </a>
                    </div>

                    <!-- Khối để lại số điện thoại 
                    <div class="contact-box p-3 rounded shadow-sm mt-3">
                        <p class="fw-bold text-danger mb-2">
                            Bạn hãy để lại số điện thoại, chúng tôi sẽ liên lạc lại với bạn ngay
                        </p>
                        <div class="d-flex">
                            <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control me-2" 
                                placeholder="Điện thoại (*)"></asp:TextBox>
                            <asp:Button ID="btnSendPhone" runat="server" Text="Gửi" 
                                CssClass="btn btn-success fw-bold px-4" />
                        </div>
                    </div> -->

                </div>
            </div>
        </div>
    </div>
</asp:Content>
