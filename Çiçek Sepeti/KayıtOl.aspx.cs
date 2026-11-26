using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace Çiçek_Sepeti
{
    public partial class KayıtOl : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {

            // Yeni kayıt yapan kod

            SqlCommand komut = new SqlCommand("Insert into Kullanicilar(AdSoyad,Email,Sifre,Rol,AktifMi) values(@padsoyad,@pmail,@ppass,@prol,@paktif)", SqlBaglanti.baglan);
            SqlBaglanti.BaglantiKontrol();

            String Adsoyad = txt_AdSoyad.Text;

            try
            {
                    if (string.IsNullOrWhiteSpace(txt_AdSoyad.Text) ||
                        string.IsNullOrWhiteSpace(txt_Email.Text) ||
                        string.IsNullOrWhiteSpace(txt_Sifre.Text))
                {
                    txt_Kontrol.Text = "Lütfen tüm alanları doldurunuz.";
                }
                else
                {
                    komut.Parameters.AddWithValue("@padsoyad", txt_AdSoyad.Text);
                    komut.Parameters.AddWithValue("@pmail", txt_Email.Text);
                    komut.Parameters.AddWithValue("@ppass", txt_Sifre.Text);
                    komut.Parameters.AddWithValue("@prol", "musteri");
                    komut.Parameters.AddWithValue("@paktif", true);
                    komut.ExecuteNonQuery();
                    txt_Kontrol.Text = "Kayıt Başarılı";
                    SqlBaglanti.baglan.Close();
                }

            }
            catch (Exception ex)
            {
                txt_Kontrol.Text = "Hatalı Giriş";
                Response.Write(ex.Message);
            }


        }
    }
}