<%@ Page Title="Hoa Tươi Online 24h " Language="C#" MasterPageFile="~/Site.Master" 
    AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="HoaTuoiShop._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <h3 class="text-success mb-4">Sản phẩm nổi bật</h3>

    <div class="row g-4">

        <asp:Repeater ID="rptProducts" runat="server">
            <ItemTemplate>

                <div class="col-6 col-md-4 col-lg-3">
                    <div class="card h-100 shadow-sm border-0">

                        <img src='<%# ResolveUrl(Eval("HinhAnh").ToString()) %>' 
                             class="card-img-top rounded-top" 
                             alt='<%# Eval("TenSP") %>' 
                             style="height: 260px; object-fit: cover;" />

                        <div class="card-body d-flex flex-column">
                            <h6 class="card-title text-truncate"><%# Eval("TenSP") %></h6>

                            <p class="mb-2">
                                <span class="text-muted"><del><%# Eval("GiaGoc", "{0:N0}") %>đ</del></span>
                                <span class="text-danger fw-bold ms-2"><%# Eval("GiaKhuyenMai", "{0:N0}") %>đ</span>
                            </p>

                            <div class="mt-auto d-grid gap-2">
                                <asp:Button ID="btnAddToCart" runat="server" Text="Thêm vào giỏ"
                                    CommandArgument='<%# Eval("MaSP") %>' OnCommand="AddToCart_Command" 
                                    CssClass="btn btn-success btn-sm"/>
                                <a href='ProductDetail.aspx?id=<%# Eval("MaSP") %>' class="btn btn-outline-primary btn-sm">Xem chi tiết</a>
                            </div>

                        </div>
                    </div>
                </div>

            </ItemTemplate>
        </asp:Repeater>

    </div>
</asp:Content>
