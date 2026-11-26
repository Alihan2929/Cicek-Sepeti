using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace Çiçek_Sepeti
{
    public partial class Siparislerim : System.Web.UI.Page
    {
        void Listele()
        {

            //Kullanıcının siparişlerini listeleme

            int kullaniciID = Convert.ToInt32(Session["KullaniciID"]);
            SqlCommand komut = new SqlCommand("select s.Adet,s.Durum,s.Tutar,s.AdSoyad,s.Sehir,s.Adres,s.SiparisTarihi,s.Telefon,s.CicekID, c.ResimYolu,c.CicekID from Siparis s join Cicekler c on s.CicekID = c.CicekID where s.KullaniciID=@pkullaniciID", SqlBaglanti.baglan);
            komut.Parameters.AddWithValue("@pkullaniciID", kullaniciID);
            SqlBaglanti.BaglantiKontrol();
            SqlDataReader dr = komut.ExecuteReader();
            DataList1.DataSource = dr;
            DataList1.DataBind();
            dr.Close();

        }
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Listele();
            }
        }
        protected void Button1_Click2(object sender, EventArgs e)
        {

            // Seçilen çiçek için yorumlar sayfasına git

            int cicekID = Convert.ToInt32(((Button)sender).CommandArgument);
            Response.Redirect("Yorumlar.aspx?id=" + cicekID);
        }
    }
}