using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace Çiçek_Sepeti
{
    public partial class Satis : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {


            if (txt_CicekAdi.Text.Equals("") || txt_Aciklama.Text.Equals("") || txt_Fiyat.Text.Equals("") || Convert.ToInt32(txt_Fiyat.Text) < 0 || txt_Resim.Text.Equals("") || txt_Stok.Text.Equals(""))
            {
                Response.Write("<script>alert('Lütfen tüm alanları eksiksiz ve doğru şekilde doldurunuz.');</script>");
            }
            else
            {
                try
                {
                    int kullaniciID = Convert.ToInt32(Session["KullaniciID"]);
                    SqlCommand komut = new SqlCommand("Insert into Cicekler(CicekAdi,KullaniciID,Aciklama,Fiyat,StokAdedi,ResimYolu,AktifMi) values(@pcicekadi,@pid ,@paciklama,@pfiyat, @pstok, @presim,@paktif)", SqlBaglanti.baglan);
                    SqlBaglanti.BaglantiKontrol();
                    komut.Parameters.AddWithValue("@pcicekadi", txt_CicekAdi.Text);
                    komut.Parameters.AddWithValue("@pid", kullaniciID);
                    komut.Parameters.AddWithValue("@paciklama", txt_Aciklama.Text);
                    komut.Parameters.AddWithValue("@pfiyat", txt_Fiyat.Text);
                    komut.Parameters.AddWithValue("@pstok", txt_Stok.Text);
                    komut.Parameters.AddWithValue("@presim", txt_Resim.Text);
                    komut.Parameters.AddWithValue("@paktif", "False");
                    komut.ExecuteNonQuery();
                }
                catch
                {
                    lbl_Uyari.Text = "Stok - değerde olamaz!";
                }
            }


        }
    }
}