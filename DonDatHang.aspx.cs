using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Lab_02
{
    public partial class DonDatHang : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            ValidationSettings.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
            if (!IsPostBack)
            {
                ddlLoaiBanh.Items.Add(new ListItem("Chọn loại bánh", ""));
                ddlLoaiBanh.Items.Add(new ListItem("Bánh Croissant bơ", "250"));
                ddlLoaiBanh.Items.Add(new ListItem("Bánh bò nướng", "123"));
                ddlLoaiBanh.Items.Add(new ListItem("Patés chauds", "50"));
                ddlLoaiBanh.Items.Add(new ListItem("Hamburger", "1500"));

                // Ẩn hóa đơn khi mới tải trang
                lblHoaDon.Visible = false;
            }
        }

        protected void btnThem_Click(object sender, ImageClickEventArgs e)
        {
            // Ẩn hóa đơn
            lblHoaDon.Visible = false;

            if (Page.IsValid)
            {
                string tenBanh = ddlLoaiBanh.SelectedItem.Text;
                string soLuongText = txtSoLuong.Text.Trim();
                int soLuong = 0;

                if (ddlLoaiBanh.SelectedIndex == 0)
                {
                    // Thông báo nếu chưa chọn bánh
                    Page.ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Vui lòng chọn loại bánh');", true);
                    return;
                }

                if (int.TryParse(soLuongText, out soLuong) && soLuong > 0)
                {
                    // Định dạng: Tên bánh (Số lượng)
                    string itemText = $"{tenBanh} ({soLuong})";
                    lstDanhSachBanh.Items.Add(new ListItem(itemText));

                    // Reset số lượng sau khi thêm
                    txtSoLuong.Text = "1";
                }
            }
        }

        protected void btnXoa_Click(object sender, ImageClickEventArgs e)
        {
            lblHoaDon.Visible = false;

            List<ListItem> itemsToRemove = new List<ListItem>();

            foreach (ListItem item in lstDanhSachBanh.Items)
            {
                if (item.Selected)
                {
                    itemsToRemove.Add(item);
                }
            }

            foreach (ListItem item in itemsToRemove)
            {
                lstDanhSachBanh.Items.Remove(item);
            }
        }

        protected void btnDonHang_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                string khachHang = txtKhachHang.Text;
                string diaChi = txtDiaChi.Text;
                string maSoThue = txtMaSoThue.Text;

                string htmlHoaDon = $@"
                    <div style='border: 2px solid green; padding: 10px; width: 100%; margin: 10px 0;'>
                        <h3 style='text-align: center; color: #990000;'>HÓA ĐƠN ĐẶT HÀNG</h3>
                        <p><strong>Khách hàng:</strong> {khachHang}</p>
                        <p><strong>Địa chỉ:</strong> {diaChi}</p>
                        <p><strong>Mã số thuế:</strong> {maSoThue}</p>
                        <hr/>
                        <p><strong>Đặt các loại bánh sau:</strong></p>
                        <table style='width: 100%; border-collapse: collapse;'>
                            <tr>
                                <th style='border: 1px solid #ccc; padding: 5px; text-align: left; background-color: #f2f2f2;'>Tên bánh</th>
                                <th style='border: 1px solid #ccc; padding: 5px; text-align: right; background-color: #f2f2f2; width: 100px;'>Số lượng</th>
                            </tr>
                ";

                foreach (ListItem item in lstDanhSachBanh.Items)
                {
                    string fullText = item.Text;
                    int openParen = fullText.LastIndexOf('(');
                    int closeParen = fullText.LastIndexOf(')');

                    string tenBanh = fullText;
                    string soLuong = "0";

                    if (openParen > 0 && closeParen > openParen)
                    {
                        tenBanh = fullText.Substring(0, openParen).Trim();
                        soLuong = fullText.Substring(openParen + 1, closeParen - openParen - 1).Trim();
                        
                        if (int.TryParse(soLuong, out int sl))
                        {
                            soLuong = sl.ToString("N0"); // 1500 -> 1,500
                        }
                    }

                    htmlHoaDon += $@"
                        <tr>
                            <td style='border: 1px solid #ccc; padding: 5px; text-align: left;'>{tenBanh}</td>
                            <td style='border: 1px solid #ccc; padding: 5px; text-align: right;'>{soLuong}</td>
                        </tr>
                    ";
                }

                htmlHoaDon += $@"
                        </table>
                    </div>
                ";

                lblHoaDon.Text = htmlHoaDon;
                lblHoaDon.Visible = true;
            }
            else
            {
                lblHoaDon.Visible = false;
            }
        }
    }
}