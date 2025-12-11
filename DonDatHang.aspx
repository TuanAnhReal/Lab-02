<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DonDatHang.aspx.cs" Inherits="Lab_02.DonDatHang" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>ĐƠN ĐẶT HÀNG</title>
    <style type="text/css">
        .auto-style1 {
            width: 74%;
            height: 211px;
        }
        .auto-style2 {
            color: #009933;
            text-align: center;
            height: 147px;
        }
        .auto-style3 {
            height: 20px;
            text-align: center;
        }
        .auto-style4 {
            width: 213px;
        }
        .auto-style5 {
            width: 213px;
            color: #009933;
            text-align: center;
            height: 147px;
        }
        .auto-style13 {
            background-color: #00FF00;
        }
        .auto-style14 {
            width: 213px;
            height: 23px;
        }
        .auto-style15 {
            height: 23px;
        }
        table {
            border: 2px solid green; /* viền ngoài */
            border-collapse: collapse; /* gộp viền */
        }
        .auto-style16 {
            width: 90px;
        }
        .auto-style17 {
            width: 74%;
            height: 89px;
            margin-top: 11px;
        }
        .auto-style19 {
            width: 77%;
            height: 19px;
        }
        .auto-style20 {
            width: 86%;
            height: 21px;
        }
        .auto-style21 {
            width: 69%;
            height: 19px;
        }
        .auto-style23 {
            margin-bottom: 1px;
        }
        .auto-style24 {
            text-align: center;
            height: 38px;
        }
        /* Style for validation messages */
        .validator {
            color: red;
            font-weight: bold;
        }
    </style>
</head>
<body style="height: 366px; width: 849px; margin-top: 24px">
    <form id="form1" runat="server">
        <table cellpadding="1" cellspacing="1" class="auto-style1" align="center">
            <tr>
                <td class="auto-style3" colspan="2" style="color: #006600; background-color: #66FF99; border:2px solid green;">
                    <h2><strong>ĐƠN ĐẶT HÀNG</strong></h2>
                </td>
            </tr>
            <tr>
                <td class="auto-style14">Khách hàng</td>
                <td class="auto-style15">
                    <asp:TextBox ID="txtKhachHang" runat="server" CssClass="auto-style21"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvKhachHang" runat="server" ControlToValidate="txtKhachHang" ErrorMessage="Họ tên không được bỏ trống" CssClass="validator">(*)</asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style4">Địa chỉ</td>
                <td>
                    <asp:TextBox ID="txtDiaChi" runat="server" CssClass="auto-style20"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style4">Mã số thuế</td>
                <td>
                    <asp:TextBox ID="txtMaSoThue" runat="server" CssClass="auto-style19"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvMaSoThue" runat="server" ControlToValidate="txtMaSoThue" ErrorMessage="Mã số thuế không được bỏ trống" CssClass="validator">(*)</asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style5" style="border:2px solid green;">
                    Chọn các loại bánh sau:
                    <asp:DropDownList ID="ddlLoaiBanh" runat="server" Height="16px" Width="207px" CssClass="auto-style23"></asp:DropDownList>
                    Số lượng
                    <asp:TextBox ID="txtSoLuong" runat="server" Text="1" TextMode="Number" CssClass="auto-style16"></asp:TextBox> cái
                    <asp:RequiredFieldValidator ID="rfvSoLuong" runat="server" ControlToValidate="txtSoLuong" ErrorMessage="Số lượng không được bỏ trống" CssClass="validator">(*)</asp:RequiredFieldValidator>
                    <asp:RangeValidator ID="rvSoLuong" runat="server" ControlToValidate="txtSoLuong" ErrorMessage="Số lượng phải &gt; 0" CssClass="validator" MinimumValue="1" MaximumValue="10000000" Type="Integer" Display="Dynamic">(*)</asp:RangeValidator>
                    <br />
                    <asp:ImageButton ID="btnThem" runat="server" Height="23px" ImageUrl="~/Images/Add.gif" Width="27px" OnClick="btnThem_Click" />
                </td>
                <td class="auto-style2" style="border:2px solid green;">
                    Danh sách bánh được đặt:
                    <asp:ListBox ID="lstDanhSachBanh" runat="server" SelectionMode="Multiple" Rows="5" CssClass="auto-style17"></asp:ListBox>
                    <asp:ImageButton ID="btnXoa" runat="server" Height="23px" ImageUrl="~/Images/delete.gif" Width="27px" OnClick="btnXoa_Click" CausesValidation="False" />
                </td>
            </tr>
            <tr>
                <td class="auto-style24" colspan="2" style="border:2px solid green;">
                    <asp:Button ID="btnDonHang" runat="server" Text="In đơn đặt hàng" CssClass="auto-style13" OnClick="btnDonHang_Click" />
                    <br />
                    <asp:ValidationSummary ID="ValidationSummary1" runat="server" ForeColor="Red" />
                </td>
            </tr>
            <tr>
                <td colspan="2">
                    <asp:Label ID="lblHoaDon" runat="server" Text="" Visible="False"></asp:Label>
                </td>
            </tr>
        </table>
    </form>
</body>
</html>