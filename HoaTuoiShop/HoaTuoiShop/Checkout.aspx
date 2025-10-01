<%@ Page Title="Thanh toán" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="Checkout.aspx.cs" Inherits="HoaTuoiShop.Checkout" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container my-5">
        <h2 class="mb-4 text-success">
            <i class="bi bi-credit-card"></i> Thanh toán
        </h2>

        <div class="row g-4">
            <!-- Cột trái: Thông tin khách hàng + danh sách thanh toán -->
            <div class="col-lg-6">
                <div class="card shadow-sm mb-4">
                    <div class="card-header bg-info text-white fw-bold">
                        <i class="bi bi-person-lines-fill"></i> Thông tin khách hàng
                    </div>
                    <div class="card-body">
                        <div class="mb-3">
                            <label for="txtHoTen" class="form-label">Họ và tên</label>
                            <asp:TextBox ID="txtHoTen" runat="server" CssClass="form-control" />
                        </div>
                        <div class="mb-3">
                            <label for="txtSDT" class="form-label">Số điện thoại</label>
                            <asp:TextBox ID="txtSDT" runat="server" CssClass="form-control" />
                        </div>
                        <div class="mb-3">
                            <label for="txtDiaChi" class="form-label">Địa chỉ</label>
                            <asp:TextBox ID="txtDiaChi" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2" />
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Phương thức thanh toán</label>
                            <asp:RadioButtonList ID="rblPhuongThuc" runat="server" CssClass="ms-2">
                                <asp:ListItem Text="💵 Tiền mặt" Value="Tiền mặt" />
                                <asp:ListItem Text="🏦 Chuyển khoản" Value="Chuyển khoản" />
                            </asp:RadioButtonList>
                        </div>
                    </div>
                </div>

                <!-- Danh sách thanh toán -->
                <div class="card shadow-sm">
                    <div class="card-header bg-success text-white fw-bold">
                        <i class="bi bi-list-check"></i> Danh sách thanh toán
                    </div>
                    <div class="card-body p-0">
                        <asp:GridView ID="gvThanhToan" runat="server" AutoGenerateColumns="False"
                            CssClass="table table-bordered table-hover text-center align-middle mb-0">
                            <Columns>
                                <asp:BoundField DataField="MaTT" HeaderText="Mã TT" />
                                <asp:BoundField DataField="MaDH" HeaderText="Mã ĐH" />
                                <asp:BoundField DataField="PhuongThuc" HeaderText="Phương thức" />
                                <asp:BoundField DataField="SoTien" HeaderText="Số tiền" DataFormatString="{0:N0} đ" />
                                <asp:BoundField DataField="NgayThanhToan" HeaderText="Ngày" DataFormatString="{0:dd/MM/yyyy}" />
                                <asp:BoundField DataField="TrangThai" HeaderText="Trạng thái" />
                            </Columns>
                        </asp:GridView>
                    </div>
                </div>
            </div>

            <!-- Cột phải: Giỏ hàng -->
            <div class="col-lg-6">
                <div class="card shadow-sm">
                    <div class="card-header bg-primary text-white fw-bold">
                        <i class="bi bi-cart4"></i> Sản phẩm trong giỏ hàng
                    </div>
                    <div class="card-body">
                        <asp:Repeater ID="rptCart" runat="server">
                            <HeaderTemplate>
                                <table class="table table-bordered text-center align-middle">
                                    <thead class="table-light">
                                        <tr>
                                            <th>Hình ảnh</th>
                                            <th>Tên SP</th>
                                            <th>Số lượng</th>
                                            <th>Thành tiền</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                            </HeaderTemplate>

                            <ItemTemplate>
                                <tr>
                                    <td><img src='<%# Eval("HinhAnh") %>' style="width:60px;" class="img-thumbnail" /></td>
                                    <td><%# Eval("TenSP") %></td>
                                    <td><%# Eval("SoLuong") %></td>
                                    <td><%# string.Format("{0:N0} đ", Eval("ThanhTien")) %></td>
                                </tr>
                            </ItemTemplate>

                            <FooterTemplate>
                                    </tbody>
                                </table>
                            </FooterTemplate>
                        </asp:Repeater>

                        <!-- Tổng cộng -->
                        <div class="text-end fw-bold mt-3 fs-5">
                            Tổng cộng: <asp:Label ID="lblTotal" runat="server" CssClass="text-danger" />
                        </div>

                        <!-- Nút xác nhận -->
                        <div class="mt-3 text-center">
                            <asp:Button ID="btnThanhToan" runat="server" Text="💳 Xác nhận thanh toán"
                                CssClass="btn btn-lg btn-success px-4"
                                OnClick="btnThanhToan_Click" />
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
