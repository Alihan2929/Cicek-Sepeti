using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace Çiçek_Sepeti
{
    public partial class Sepet : System.Web.UI.Page
    {
        void Listele()
        {

            //Favorilerdeki çiçekleri listeleme

            SqlCommand komut = new SqlCommand("SELECT s.KullaniciID, s.CicekID,c.Fiyat, c.Aciklama, c.CicekAdi,c.ResimYolu, c.CicekID FROM Favoriler s join Cicekler c on c.CicekID = s.CicekID where s.KullaniciID=@pkullaniciID", SqlBaglanti.baglan);
            SqlBaglanti.BaglantiKontrol();
            int kullaniciID = Convert.ToInt32(Session["KullaniciID"]);
            komut.Parameters.AddWithValue("@pkullaniciID", kullaniciID);
            SqlDataReader dr = komut.ExecuteReader();
            DataList1.DataSource = dr;
            DataList1.DataBind();
            SqlBaglanti.baglan.Close();
        }
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["KullaniciID"] == null)
            {
                Response.Redirect("GirisYap.aspx");
            }
            if (!IsPostBack)
            {
                Listele();
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {


            //Favorilerdeki çiçeği kaldırma
            int cicekID = Convert.ToInt32((sender as Button).CommandArgument);
            int kullaniciID = Convert.ToInt32(Session["KullaniciID"]);
            SqlCommand komut = new SqlCommand("Delete From Favoriler WHERE CicekID=@pcicekID and KullaniciID=@pkullaniciid", SqlBaglanti.baglan);
            SqlBaglanti.BaglantiKontrol();
            komut.Parameters.AddWithValue("@pcicekID", cicekID);
            komut.Parameters.AddWithValue("@pkullaniciid", kullaniciID);
            komut.ExecuteNonQuery();
            Listele();

        }


        protected void Button2_Click(object sender, EventArgs e)
        {

            //Favorilerdeki çiçeği sepete gönderme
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
            Listele();
        }
    }
}