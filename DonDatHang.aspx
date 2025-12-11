<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DonDatHang.aspx.cs" Inherits="Lab_02.DonDatHang" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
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
        border: 2px solid green;     /* viền ngoài */
        border-collapse: collapse;   /* gộp viền */
    }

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
                    <input id="Text1" class="auto-style21" type="text" /></td>
            </tr>
            <tr>
                <td class="auto-style4">Địa chỉ</td>
                <td>
                    <input id="Text2" class="auto-style20" type="text" /></td>
            </tr>
            <tr>
                <td class="auto-style4">Mã số thuế</td>
                <td>
                    <input id="Text3" class="auto-style19" type="text" /></td>
            </tr>
            <tr>
                <td class="auto-style5" style="border:2px solid green;">
                    Chọn các loại bánh sau:
                    <asp:DropDownList ID="DropDownList1" runat="server" Height="16px" Width="207px" CssClass="auto-style23">
                    </asp:DropDownList>
                    Số lượng
                    <input id="Text4" type="number" class="auto-style16" /> cái
                    
                    <br />
                    <asp:ImageButton ID="ImageButton1" runat="server" Height="23px" ImageUrl="~/Images/Add.gif" Width="27px" OnClick="ImageButton1_Click" />
                </td>
                <td class="auto-style2" style="border:2px solid green;">
                    Danh sách bánh được đặt:
                    <textarea id="TextArea1" class="auto-style17" name="S1"></textarea>
                    <asp:ImageButton ID="ImageButton2" runat="server" Height="23px" ImageUrl="~/Images/delete.gif" Width="27px" />
                </td>
            </tr>
            <tr>
                <td class="auto-style24" colspan="2" style="border:2px solid green;" >
                    <input id="Button1" type="button" value="In đơn đặt hàng" class="auto-style13" />
                </td>
            </tr>
        </table>
    </form>
</body>
</html>