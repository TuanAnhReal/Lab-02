<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DangKyThanhVien.aspx.cs" Inherits="Lab_02.DangKyThanhVien" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Đăng Ký Thành Viên</title>
    <style type="text/css">
        .main-table {
            width: 700px;
            border-collapse: collapse;
            font-family: Arial, sans-serif;
        }
        .header-cell {
            background-color: #CCCCFF;
            font-weight: bold;
            text-align: center;
            padding: 5px;
            border: 1px solid #000;
        }
        .subheader-cell {
            background-color: #DDDDFF;
            font-weight: bold;
            padding: 5px;
            border: 1px solid #000;
        }
        .label-cell {
            padding: 5px;
            border: 1px solid #000;
            width: 150px;
        }
        .input-cell {
            padding: 5px;
            border: 1px solid #000;
        }
        .validator {
            color: red;
            font-weight: bold;
            margin-left: 5px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div style="text-align: center;">
            <table class="main-table" align="center">
                <tr>
                    <td colspan="3" class="header-cell">HỒ SƠ ĐĂNG KÝ</td>
                </tr>
                <tr>
                    <td colspan="3" class="subheader-cell">Thông tin đăng nhập</td>
                </tr>
                <tr>
                    <td class="label-cell">Tên đăng nhập</td>
                    <td class="input-cell">
                        <asp:TextBox ID="txtTendn" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvTendn" runat="server" ControlToValidate="txtTendn" ErrorMessage="(*) Tên đăng nhập không được rỗng" CssClass="validator" Text="(*)"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="revTendn" runat="server" ControlToValidate="txtTendn" ErrorMessage="(*) Tên đăng nhập không hợp lệ" CssClass="validator"
                            ValidationExpression="^[\w&_!]{8,16}$" Text="(*)">
                        </asp:RegularExpressionValidator>
                        <asp:CustomValidator ID="cvTendnLength" runat="server" ControlToValidate="txtTendn" ErrorMessage="(*) Tên đăng nhập tối đa 16 ký tự" CssClass="validator" OnServerValidate="cvTendnLength_ServerValidate" Text="(*)"></asp:CustomValidator>
                    </td>
                </tr>
                <tr>
                    <td class="label-cell">Mật khẩu</td>
                    <td class="input-cell">
                        <asp:TextBox ID="txtMatkhau" runat="server" TextMode="Password"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvMatkhau" runat="server" ControlToValidate="txtMatkhau" ErrorMessage="(*) Mật khẩu không được rỗng" CssClass="validator" Text="(*)"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td class="label-cell">Nhập lại mật khẩu</td>
                    <td class="input-cell">
                        <asp:TextBox ID="txtNhaplai" runat="server" TextMode="Password"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvNhaplai" runat="server" ControlToValidate="txtNhaplai" ErrorMessage="(*) Mật khẩu nhập lại không được rỗng" CssClass="validator" Display="Dynamic" Text="(*)"></asp:RequiredFieldValidator>
                        <asp:CompareValidator ID="cvNhaplai" runat="server" ControlToValidate="txtNhaplai" ControlToCompare="txtMatkhau" ErrorMessage="(*) Mật khẩu nhập lại không đúng" CssClass="validator" Text="(*)"></asp:CompareValidator>
                    </td>
                </tr>
                <tr>
                    <td colspan="3" class="subheader-cell">Thông tin cá nhân</td>
                </tr>
                <tr>
                    <td class="label-cell">Họ tên khách hàng</td>
                    <td class="input-cell">
                        <asp:TextBox ID="txtHoten" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvHoten" runat="server" ControlToValidate="txtHoten" ErrorMessage="(*) Họ tên không được rỗng" CssClass="validator" Text="(*)"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td class="label-cell">Ngày sinh</td>
                    <td class="input-cell">
                        <asp:DropDownList ID="ddlNgay" runat="server"></asp:DropDownList> /
                        <asp:DropDownList ID="ddlThang" runat="server"></asp:DropDownList> /
                        <asp:DropDownList ID="ddlNam" runat="server"></asp:DropDownList>
                        <asp:RequiredFieldValidator ID="rfvNgay" runat="server" ControlToValidate="ddlNgay" ErrorMessage="(*) Chưa chọn ngày sinh" CssClass="validator" InitialValue="-- Ngày --" Text="(*)"></asp:RequiredFieldValidator>
                        <asp:RequiredFieldValidator ID="rfvThang" runat="server" ControlToValidate="ddlThang" ErrorMessage="(*) Chưa chọn tháng sinh" CssClass="validator" InitialValue="-- Tháng --" Text="(*)"></asp:RequiredFieldValidator>
                        <asp:RequiredFieldValidator ID="rfvNam" runat="server" ControlToValidate="ddlNam" ErrorMessage="(*) Chưa chọn năm sinh" CssClass="validator" InitialValue="-- Năm --" Text="(*)"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td class="label-cell">Email</td>
                    <td class="input-cell">
                        <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
                        <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="(*) Email không hợp lệ" CssClass="validator"
                            ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" Text="(*)"></asp:RegularExpressionValidator>
                    </td>
                </tr>
                <tr>
                    <td class="label-cell">Thu nhập</td>
                    <td class="input-cell">
                        <asp:TextBox ID="txtThunhap" runat="server"></asp:TextBox> (VNĐ)
                        <asp:RangeValidator ID="rvThunhap" runat="server" ControlToValidate="txtThunhap" ErrorMessage="(*) Thu nhập phải trong khoảng [1,000,000 - 50,000,000]" CssClass="validator"
                            MinimumValue="1000000" MaximumValue="50000000" Type="Integer" Text="(*)"></asp:RangeValidator>
                    </td>
                </tr>
                <tr>
                    <td class="label-cell">Giới tính</td>
                    <td class="input-cell">
                        <asp:RadioButton ID="rdoNam" runat="server" GroupName="GioiTinh" Text="Nam" Checked="True" />
                        <asp:RadioButton ID="rdoNu" runat="server" GroupName="GioiTinh" Text="Nữ" />
                    </td>
                </tr>
                <tr>
                    <td class="label-cell">Địa chỉ</td>
                    <td class="input-cell">
                        <asp:TextBox ID="txtDiachi" runat="server" TextMode="MultiLine"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="label-cell">Điện thoại</td>
                    <td class="input-cell">
                        <asp:TextBox ID="txtDienthoai" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td colspan="3" style="text-align: center; padding: 10px;">
                        <asp:Button ID="btnDangky" runat="server" Text="Đăng ký" OnClick="btnDangky_Click" CausesValidation="False" />
                        <asp:ValidationSummary ID="vsBangloi" runat="server" ShowSummary="True" HeaderText="Danh sách lỗi:" BorderStyle="Solid" ForeColor="Red" />
                    </td>
                </tr>
            </table>

            <asp:Label ID="lblHoSoKhachHang" runat="server" Text="" Visible="False" Style="margin-top: 20px; text-align: left;"></asp:Label>
        </div>
    </form>
</body>
</html>