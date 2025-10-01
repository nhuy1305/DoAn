<%@ Page Title="Chi tiết đơn hàng" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="OrderDetails.aspx.cs" Inherits="HoaTuoiShop.OrderDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container my-5">
        <h2 class="text-success">📦 Chi tiết đơn hàng</h2>
        <asp:Label ID="lblMessage" runat="server" CssClass="text-danger fw-bold"></asp:Label>
        <asp:Repeater ID="rptOrderDetails" runat="server">
            <HeaderTemplate>
                <table class="table table-bordered mt-3">
                    <thead class="table-light">
                        <tr>
                            <th>Mã SP</th>
                            <th>Số lượng</th>
                            <th>Giá bán</th>
                            <th>Thành tiền</th>
                        </tr>
                    </thead>
                    <tbody>
            </HeaderTemplate>
            <ItemTemplate>
                <tr>
                    <td><%# Eval("MaSP") %></td>
                    <td><%# Eval("SoLuong") %></td>
                    <td><%# string.Format("{0:N0} đ", Eval("GiaBan")) %></td>
                    <td><%# string.Format("{0:N0} đ", Convert.ToInt32(Eval("SoLuong")) * Convert.ToDecimal(Eval("GiaBan"))) %></td>
                </tr>
            </ItemTemplate>
            <FooterTemplate>
                    </tbody>
                </table>
            </FooterTemplate>
        </asp:Repeater>
    </div>
</asp:Content>
