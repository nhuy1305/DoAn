<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" 
    CodeBehind="ProductDetail.aspx.cs" Inherits="HoaTuoiShop.Views.SanPham.ProductDetail" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container my-5">
        <div class="row g-4">

            <!-- Ảnh sản phẩm -->
            <div class="col-md-5">
                <asp:Image ID="imgProduct" runat="server" CssClass="img-fluid rounded shadow-sm w-100" />
            </div>

            <!-- Thông tin sản phẩm -->
            <div class="col-md-7">
                <h2 class="text-success fw-bold mb-3" id="lblTenSP" runat="server"></h2>

                <p class="mb-2">
                    <span class="text-muted"><del id="lblGiaGoc" runat="server"></del></span>
                    <span class="text-danger fw-bold fs-4 ms-2" id="lblGiaKM" runat="server"></span>
                </p>

                <p><strong>Loại hoa:</strong> <span id="lblLoaiHoa" runat="server"></span></p>
                <p><strong>Số lượng còn lại:</strong> <span id="lblSoLuong" runat="server"></span></p>
                <p><strong>Ngày tạo:</strong> <span id="lblNgayTao" runat="server"></span></p>

                <h5 class="mt-4">Mô tả sản phẩm</h5>
                <p id="lblMoTa" runat="server" class="text-muted"></p>

                <div class="mt-4 d-flex gap-2">
                    <asp:Button ID="btnAddToCart" runat="server" Text="Thêm vào giỏ"
                        CssClass="btn btn-success px-4"
                        OnClick="btnAddToCart_Click" />
                    <a href="Default.aspx" class="btn btn-outline-secondary">Quay lại</a>
                </div>
            </div>
        </div>
    </div>
</asp:Content>

