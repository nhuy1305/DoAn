<%@ Page Title="Giỏ hàng" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="Cart.aspx.cs" Inherits="HoaTuoiShop.Cart" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container my-5">
        <h2 class="mb-4 text-success">🛒 Giỏ hàng của bạn</h2>

        <asp:Repeater ID="rptCart" runat="server">
            <HeaderTemplate>
                <table class="table table-bordered text-center align-middle">
                    <thead class="table-light">
                        <tr>
                            <th>STT</th>
                            <th>Hình ảnh</th>
                            <th>Sản phẩm</th>
                            <th>Giá</th>
                            <th>Số lượng</th>
                            <th>Thành tiền</th>
                        </tr>
                    </thead>
                    <tbody>
            </HeaderTemplate>

            <ItemTemplate>
                <tr>
                    <td><%# Container.ItemIndex + 1 %></td>
                    <td>
                        <img src='<%# Eval("HinhAnh") %>' alt='<%# Eval("TenSP") %>' style="width:80px; height:auto;" />
                    </td>
                    <td>
                        <%# Eval("TenSP") %>
                        <asp:HiddenField ID="hfMaSP" runat="server" Value='<%# Eval("MaSP") %>' />
                    </td>
                    <td><%# string.Format("{0:N0} đ", Eval("GiaBan")) %></td>
                    <td>
                        <asp:TextBox ID="txtQuantity" runat="server"
                            Text='<%# Eval("SoLuong") %>'
                            CssClass="form-control"
                            Style="width:80px; margin:auto;"
                            TextMode="Number"
                            Min="1" />
                    </td>
                    <td><%# string.Format("{0:N0} đ", Eval("ThanhTien")) %></td>
                </tr>
            </ItemTemplate>


            <FooterTemplate>
                    </tbody>
                </table>
            </FooterTemplate>
        </asp:Repeater>

        <!-- Tổng cộng -->
        <div class="d-flex justify-content-end fw-bold fs-5 mt-3">
            <span class="me-2">Tổng cộng:</span>
            <span class="text-danger" style="font-size:1.2rem;">
                <asp:Label ID="lblTotal" runat="server"></asp:Label>
            </span>
        </div>

        <!-- Nút hành động -->
        <div class="mt-3 d-flex justify-content-start gap-2">
            <asp:Button ID="btnContinue" runat="server" Text="🛍 Tiếp tục mua hàng" CssClass="btn btn-secondary" OnClick="btnContinue_Click" />
            <asp:Button ID="btnUpdate" runat="server" Text="🔄 Cập nhật" CssClass="btn btn-warning" OnClick="btnUpdate_Click" />
            <asp:Button ID="btnDeleteAll" runat="server" Text="❌ Xóa sản phẩm" CssClass="btn btn-danger" OnClick="btnDeleteAll_Click" />
            <asp:Button ID="btnCheckout" runat="server" Text="💳 Thanh toán" CssClass="btn btn-success" OnClick="btnCheckout_Click" />
        </div>

    </div>
</asp:Content>
