using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace Çiçek_Sepeti
{
    public partial class Yorumlar : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            //Seçilen çiçeğin değerlerini getiren kod

            SqlCommand komut = new SqlCommand("Select * from Cicekler where CicekID=@pcicekid", SqlBaglanti.baglan);
            komut.Parameters.AddWithValue("@pcicekid", Convert.ToInt32(Request.QueryString["id"]));
            SqlBaglanti.BaglantiKontrol();
            SqlDataReader dr = komut.ExecuteReader();
            DataList1.DataSource = dr;
            DataList1.DataBind();
            dr.Close();

        }

        protected void Button1_Click(object sender, EventArgs e)
        {


            try
            {
                SqlCommand komut = new SqlCommand("INSERT INTO Yorumlar(CicekID,KullaniciID,Yorum,Puan,YorumTarihi) values(@pcicekid,@pkullanicid,@pyorum,@ppuani,@ptarih)", SqlBaglanti.baglan);
                komut.Parameters.AddWithValue("@pcicekid", Convert.ToInt32(Request.QueryString["id"]));
                komut.Parameters.AddWithValue("@pkullanicid", Convert.ToInt32(Session["KullaniciID"]));
                komut.Parameters.AddWithValue("@pyorum", txt_yorum.Text);
                komut.Parameters.AddWithValue("@ppuani", Convert.ToInt32(txt_puan.Text));
                komut.Parameters.AddWithValue("@ptarih", DateTime.Now);
                SqlBaglanti.BaglantiKontrol();
                komut.ExecuteNonQuery();
            }
            catch
            {
                lbl_Uyari.Text = "Puan 1-5 Aralığında Olmalıdır!";
            }


        }
    }
}