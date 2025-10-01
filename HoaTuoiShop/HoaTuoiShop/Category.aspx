<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Category.aspx.cs" 
    Inherits="HoaTuoiShop.Category" MasterPageFile="~/MasterPage.master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <h2><asp:Label ID="lblCategory" runat="server" /></h2>

    <asp:Repeater ID="rptProducts" runat="server">
        <ItemTemplate>

            <div class="product">
                <img src='<%# Eval("Image") %>' alt='<%# Eval("Name") %>' />
                <h3><%# Eval("Name") %></h3>
                <p><%# Eval("Price", "{0:0,0}đ") %></p>
                <asp:HyperLink NavigateUrl='<%# "Product.aspx?id=" + Eval("ProductID") %>' Text="Xem chi tiết" runat="server" />
                <asp:Button CommandName="AddToCart" CommandArgument='<%# Eval("ProductID") %>' Text="Thêm vào giỏ hàng" runat="server" />
            </div>

        </ItemTemplate>
    </asp:Repeater>
</asp:Content>
