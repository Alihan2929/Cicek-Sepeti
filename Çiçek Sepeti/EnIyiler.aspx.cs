using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace Çiçek_Sepeti
{
    public partial class EnIyiler : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            //Ortalama puanı 3 ve üzeri olan çiçekleri getiren kod
            SqlCommand komut = new SqlCommand("SELECT c.Aciklama, c.CicekID, c.CicekAdi, c.ResimYolu, c.StokAdedi, AVG(y.Puan) AS OrtalamaPuan FROM Cicekler c INNER JOIN Yorumlar y ON c.CicekID = y.CicekID WHERE c.AktifMi = 1 and dbo.fn_YuksekPuanlilar(c.CicekID)=1 GROUP BY c.CicekID, c.CicekAdi, c.ResimYolu, c.StokAdedi, c.Fiyat,c.Aciklama ORDER BY OrtalamaPuan DESC", SqlBaglanti.baglan);
            SqlBaglanti.BaglantiKontrol();
            SqlDataReader dr = komut.ExecuteReader();
            DataList1.DataSource = dr;
            DataList1.DataBind();
            dr.Close();

        }

        protected void Button1_Click(object sender, EventArgs e)
        {

            //Aynı çiçeğin tekrardan favorilere eklenmemesini sağlayan sp kodu

            int cicekID = Convert.ToInt32(((Button)sender).CommandArgument);
            int kullaniciID = Convert.ToInt32(Session["KullaniciID"]);
            SqlCommand komut = new SqlCommand("sp_FavoriEkle", SqlBaglanti.baglan);
            SqlBaglanti.BaglantiKontrol();
            komut.CommandType = System.Data.CommandType.StoredProcedure;
            komut.Parameters.AddWithValue("@KullaniciID", kullaniciID);
            komut.Parameters.AddWithValue("@CicekID", cicekID);
            komut.ExecuteNonQuery();
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            //İstenen çiçeği sepete ekleme, eğer sepete eklenmek istenen çiçek sepette varsa adedini 1 arttırır

            int cicekID = Convert.ToInt32(((Button)sender).CommandArgument);
            int kullaniciID = Convert.ToInt32(Session["KullaniciID"]);
            SqlCommand komut = new SqlCommand("sp_SepeteEkle", SqlBaglanti.baglan);
            SqlCommand fytkomut = new SqlCommand("Select Fiyat from Cicekler where CicekID=@pcicekid", SqlBaglanti.baglan);
            SqlBaglanti.BaglantiKontrol();
            fytkomut.Parameters.AddWithValue("@pcicekid", cicekID);
            int fiyat = Convert.ToInt32(fytkomut.ExecuteScalar());

            komut.CommandType = System.Data.CommandType.StoredProcedure;

            komut.Parameters.AddWithValue("@kullaniciID", kullaniciID);
            komut.Parameters.AddWithValue("@cicekID", cicekID);
            komut.Parameters.AddWithValue("@fiyat", fiyat);
            komut.ExecuteNonQuery();
        }

        protected void Button3_Click(object sender, EventArgs e)
        {
            // Seçilen yorumlar sayfasına git

            Button btn = (Button)sender;
            int cicekID = Convert.ToInt32(btn.CommandArgument);
            Response.Redirect("YorumlarıGör.aspx?id=" + cicekID);
        }
    }
}