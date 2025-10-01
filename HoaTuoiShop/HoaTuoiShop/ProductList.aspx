<%@ Page Title="Quản lý sản phẩm" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="ProductList.aspx.cs" Inherits="HoaTuoiShop.ProductList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container my-5">
        <h2 class="fw-bold text-center text-success mb-4">🌸 Quản lý sản phẩm</h2>

        <!-- Form thêm sản phẩm -->
        <div class="card shadow mb-4">
            <div class="card-header bg-success text-white fw-bold">➕ Thêm sản phẩm mới</div>
            <div class="card-body">
                <div class="row g-3">
                    <div class="col-md-4">
                        <asp:TextBox ID="txtTenSP_New" runat="server" CssClass="form-control" Placeholder="Tên sản phẩm"></asp:TextBox>
                    </div>
                    <div class="col-md-2">
                        <asp:TextBox ID="txtGiaGoc_New" runat="server" CssClass="form-control text-end" Placeholder="Giá gốc"></asp:TextBox>
                    </div>
                    <div class="col-md-2">
                        <asp:TextBox ID="txtGiaKM_New" runat="server" CssClass="form-control text-end" Placeholder="Giá KM (nếu có)"></asp:TextBox>
                    </div>
                    <div class="col-md-2">
                        <asp:TextBox ID="txtSoLuong_New" runat="server" CssClass="form-control text-center" Placeholder="Số lượng"></asp:TextBox>
                    </div>
                    <div class="col-md-2">
                        <asp:DropDownList ID="ddlLoaiHoa_New" runat="server" CssClass="form-select">
                            <asp:ListItem Text="Hoa tươi cao cấp" Value="Hoa Tươi Cao Cấp"></asp:ListItem>
                            <asp:ListItem Text="Hoa Bó" Value="Hoa Bó"></asp:ListItem>
                            <asp:ListItem Text="Hoa Hộp" Value="Hoa Hộp"></asp:ListItem>
                            <asp:ListItem Text="Hoa Sinh Nhật" Value="Hoa Sinh Nhật"></asp:ListItem>
                            <asp:ListItem Text="Hoa Khai Trương" Value="Hoa Khai Trương"></asp:ListItem>
                            <asp:ListItem Text="Hoa Chúc Mừng" Value="Hoa Chúc Mừng"></asp:ListItem>
                            <asp:ListItem Text="Chậu Hoa Lan Hồ Điệp" Value="Chậu Hoa Lan Hồ Điệp"></asp:ListItem>
                            <asp:ListItem Text="Giỏ Trái Cây" Value="Giỏ Trái Cây"></asp:ListItem>
                            <asp:ListItem Text="Hoa Sen Đá" Value="Hoa Sen Đá"></asp:ListItem>
                            <asp:ListItem Text="Hoa Cưới" Value="Hoa Cưới"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-md-12">
                        <asp:TextBox ID="txtMoTa_New" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2" Placeholder="Mô tả"></asp:TextBox>
                    </div>
                    <div class="col-md-6">
                        <asp:FileUpload ID="fuHinhAnh_New" runat="server" CssClass="form-control" />
                    </div>
                    <div class="col-md-12 text-end">
                        <asp:Button ID="btnAddProduct" runat="server" Text="Thêm sản phẩm" CssClass="btn btn-success" OnClick="btnAddProduct_Click" />
                    </div>
                </div>
            </div>
        </div>
        <hr />
        <!-- GridView quản lý sản phẩm -->
        <asp:GridView ID="gvProducts" runat="server" 
            CssClass="table table-bordered table-striped text-center align-middle"
            AutoGenerateColumns="False" DataKeyNames="MaSP"
            OnRowEditing="gvProducts_RowEditing"
            OnRowCancelingEdit="gvProducts_RowCancelingEdit"
            OnRowUpdating="gvProducts_RowUpdating"
            OnRowDeleting="gvProducts_RowDeleting"
            EmptyDataText="⚠️ Hiện chưa có sản phẩm nào."
            AllowPaging="True" PageSize="10"
            PagerStyle-CssClass="pagination justify-content-center"
            HeaderStyle-CssClass="table-success fw-bold text-center"
            RowStyle-VerticalAlign="Middle">

            <Columns>
                <asp:BoundField DataField="MaSP" HeaderText="Mã SP" ReadOnly="True" ItemStyle-Width="80px" />

                <asp:TemplateField HeaderText="Tên sản phẩm">
                    <ItemTemplate><%# Eval("TenSP") %></ItemTemplate>
                    <EditItemTemplate>
                        <asp:TextBox ID="txtTenSP" runat="server" Text='<%# Bind("TenSP") %>' Width="250px" CssClass="form-control"></asp:TextBox>
                    </EditItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Giá gốc">
                    <ItemTemplate><%# String.Format("{0:N0}đ", Eval("GiaGoc")) %></ItemTemplate>
                    <EditItemTemplate>
                        <asp:TextBox ID="txtGiaGoc" runat="server" Text='<%# Bind("GiaGoc") %>' Width="120px" CssClass="form-control text-end"></asp:TextBox>
                    </EditItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Giá KM">
                    <ItemTemplate><%# String.Format("{0:N0}đ", Eval("GiaKhuyenMai")) %></ItemTemplate>
                    <EditItemTemplate>
                        <asp:TextBox ID="txtGiaKM" runat="server" Text='<%# Bind("GiaKhuyenMai") %>' Width="120px" CssClass="form-control text-end"></asp:TextBox>
                    </EditItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Ảnh">
                    <ItemTemplate>
                        <img src='<%# Eval("HinhAnh") %>' style="width:80px;height:80px;" />
                    </ItemTemplate>
                    <EditItemTemplate>
                        <asp:FileUpload ID="fuHinhAnh_Edit" runat="server" CssClass="form-control" />
                        <asp:HiddenField ID="hfOldImage" runat="server" Value='<%# Eval("HinhAnh") %>' />
                    </EditItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Mô tả">
                    <ItemTemplate>
                        <div style="max-width:400px; white-space:pre-line; text-align:left;"><%# Eval("MoTa") %></div>
                    </ItemTemplate>
                    <EditItemTemplate>
                        <asp:TextBox ID="txtMoTa" runat="server" Text='<%# Bind("MoTa") %>' TextMode="MultiLine" CssClass="form-control" Style="width:450px; height:120px;"></asp:TextBox>
                    </EditItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Số lượng">
                    <ItemTemplate><%# Eval("SoLuongTon") %></ItemTemplate>
                    <EditItemTemplate>
                        <asp:TextBox ID="txtSoLuong" runat="server" Text='<%# Bind("SoLuongTon") %>' Width="80px" CssClass="form-control text-center"></asp:TextBox>
                    </EditItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Loại sản phẩm">
                    <ItemTemplate><%# Eval("LoaiHoa") %></ItemTemplate>
                    <EditItemTemplate>
                        <asp:DropDownList ID="ddlLoaiHoa" runat="server" CssClass="form-select">
                            <asp:ListItem Text="Hoa tươi cao cấp" Value="Hoa Tươi Cao Cấp"></asp:ListItem>
                            <asp:ListItem Text="Hoa Bó" Value="Hoa Bó"></asp:ListItem>
                            <asp:ListItem Text="Hoa Hộp" Value="Hoa Hộp"></asp:ListItem>
                            <asp:ListItem Text="Hoa Sinh Nhật" Value="Hoa Sinh Nhật"></asp:ListItem>
                            <asp:ListItem Text="Hoa Khai Trương" Value="Hoa Khai Trương"></asp:ListItem>
                            <asp:ListItem Text="Hoa Chúc Mừng" Value="Hoa Chúc Mừng"></asp:ListItem>
                            <asp:ListItem Text="Chậu Hoa Lan Hồ Điệp" Value="Chậu Hoa Lan Hồ Điệp"></asp:ListItem>
                            <asp:ListItem Text="Giỏ Trái Cây" Value="Giỏ Trái Cây"></asp:ListItem>
                            <asp:ListItem Text="Hoa Sen Đá" Value="Hoa Sen Đá"></asp:ListItem>
                            <asp:ListItem Text="Hoa Cưới" Value="Hoa Cưới"></asp:ListItem>
                        </asp:DropDownList>
                    </EditItemTemplate>
                </asp:TemplateField>

                <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
            </Columns>
        </asp:GridView>
    </div>
</asp:Content>
