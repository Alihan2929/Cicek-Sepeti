using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace Çiçek_Sepeti
{
    public partial class WebForm3 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            SqlCommand komut = new SqlCommand("Select SUM(Adet) from Siparis",SqlBaglanti.baglan);
            SqlCommand cmd = new SqlCommand("SELECT ISNULL(SUM(c.Fiyat * s.Adet), 0) AS ToplamKazanc FROM Siparis s JOIN Cicekler c ON c.CicekID = s.CicekID;", SqlBaglanti.baglan);
            SqlCommand comut = new SqlCommand("Select COUNT(*) from Kullanicilar where AktifMi=1", SqlBaglanti.baglan);
            SqlBaglanti.BaglantiKontrol();
            int toplamSatis = Convert.ToInt32(komut.ExecuteScalar());
            int toplamFiyat = Convert.ToInt32(cmd.ExecuteScalar());
            int toplamKullanici = Convert.ToInt32(comut.ExecuteScalar());
            txt_ToplamSatis.Text = Convert.ToString(toplamSatis);
            txt_ToplamKar.Text = Convert.ToString(toplamFiyat);
            txt_ToplamKisi.Text = Convert.ToString(toplamKullanici);
            SqlBaglanti.baglan.Close();

        }   
    }
}