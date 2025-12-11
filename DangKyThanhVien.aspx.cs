using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Lab_02
{
    public partial class DangKyThanhVien : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                PopulateDateOfBirth();
                lblHoSoKhachHang.Visible = false;
            }
        }

        private void PopulateDateOfBirth()
        {
            // Thêm giá trị mặc định (yêu cầu cho RequiredFieldValidator)
            ddlNgay.Items.Add(new ListItem("-- Ngày --", ""));
            ddlThang.Items.Add(new ListItem("-- Tháng --", ""));
            ddlNam.Items.Add(new ListItem("-- Năm --", ""));

            // Populate Day (1 to 31)
            for (int i = 1; i <= 31; i++)
            {
                string day = i.ToString();
                ddlNgay.Items.Add(new ListItem(day, day));
            }

            // Populate Month (1 to 12)
            for (int i = 1; i <= 12; i++)
            {
                string month = i.ToString();
                ddlThang.Items.Add(new ListItem(month, month));
            }

            // Populate Year (Ví dụ: từ năm hiện tại lùi về 1950)
            int currentYear = DateTime.Now.Year;
            for (int i = currentYear; i >= 1950; i--)
            {
                string year = i.ToString();
                ddlNam.Items.Add(new ListItem(year, year));
            }
        }

        protected void cvTendnLength_ServerValidate(object source, ServerValidateEventArgs args)
        {
            if (args.Value.Length > 16)
            {
                args.IsValid = false;
            }
            else
            {
                args.IsValid = true;
            }
        }

        protected void btnDangky_Click(object sender, EventArgs e)
        { 
            if (Page.IsValid)
            {
                // Thu thập dữ liệu
                string tenDangNhap = txtTendn.Text;
                string hoTen = txtHoten.Text;
                string ngaySinh = ddlNgay.SelectedValue;
                string thangSinh = ddlThang.SelectedValue;
                string namSinh = ddlNam.SelectedValue;
                string email = txtEmail.Text;
                string thuNhap = decimal.Parse(txtThunhap.Text).ToString("N0") + " VNĐ";
                string gioiTinh = rdoNam.Checked ? "Nam" : "Nữ";
                string diaChi = txtDiachi.Text.Replace("\n", "<br/>");
                string dienThoai = txtDienthoai.Text;

                string ngaySinhFull = $"{ngaySinh}/{thangSinh}/{namSinh}";

                // Tạo và hiển thị Hồ sơ khách hàng
                string htmlHoSo = $@"
                    <div style='border: 2px solid #0000FF; padding: 15px; width: 400px; margin: 20px auto; text-align: left; background-color: #E0E0FF;'>
                        <h3 style='text-align: center; color: #0000FF;'>HỒ SƠ KHÁCH HÀNG</h3>
                        <p><strong>Tên đăng nhập:</strong> {tenDangNhap}</p>
                        <p><strong>Mật khẩu:</strong> **********</p>
                        <hr style='border-color: #0000FF;'/>
                        <p><strong>Họ tên khách hàng:</strong> {hoTen}</p>
                        <p><strong>Ngày sinh:</strong> {ngaySinhFull}</p>
                        <p><strong>Giới tính:</strong> {gioiTinh}</p>
                        <p><strong>Email:</strong> {email}</p>
                        <p><strong>Thu nhập:</strong> {thuNhap}</p>
                        <p><strong>Địa chỉ:</strong> {diaChi}</p>
                        <p><strong>Điện thoại:</strong> {dienThoai}</p>
                    </div>
                ";

                lblHoSoKhachHang.Text = htmlHoSo;
                lblHoSoKhachHang.Visible = true;
            }
            else
            {
                lblHoSoKhachHang.Visible = false;
            }
        }
    }
}