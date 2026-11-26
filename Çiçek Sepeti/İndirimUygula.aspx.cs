using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Çiçek_Sepeti
{
    public partial class İndirimUygula : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) // Sayfa ilk defa açılıyorsa doldur, buton tıklamasında tekrar doldurmasın
            {
                CicekleriGetir();
            }
        }

        void CicekleriGetir()
        {
            //İndirim uygulmak için çiçekleri dropdown listeye getiren kod


            SqlCommand komut = new SqlCommand("SELECT CicekID, CicekAdi FROM Cicekler where AktifMi=1", SqlBaglanti.baglan);
            SqlBaglanti.BaglantiKontrol();
            SqlDataReader dr = komut.ExecuteReader();

            ddl_Cicekler.DataSource = dr;
            ddl_Cicekler.DataTextField = "CicekAdi";
            ddl_Cicekler.DataValueField = "CicekID";
            ddl_Cicekler.DataBind();


            ddl_Cicekler.Items.Insert(0, new ListItem("Çiçek Seçiniz...", "0"));
            dr.Close();
        }

        protected void Button1_Click(object sender, EventArgs e)
        {

            //Seçilen çiçeğe indirim uygulayan kod

            string secilenCicekID = ddl_Cicekler.SelectedValue;
            string yeniFiyat = txt_Fiyat.Text;

            if (Convert.ToInt32(yeniFiyat) < 0 || Convert.ToInt32(yeniFiyat) > 100)
            {
                Response.Write("<script>alert('Lütfen 0 ile 100 arasında bir indirim oranı giriniz.');</script>");
            }
            else
            {
                if (secilenCicekID != "0")
                {
                    SqlCommand komut = new SqlCommand("sp_FiyatGuncelle", SqlBaglanti.baglan);
                    
                    komut.CommandType = CommandType.StoredProcedure;

                    komut.Parameters.AddWithValue("@indirimOrani", Convert.ToInt32(txt_Fiyat.Text));
                    komut.Parameters.AddWithValue("@cicekID", secilenCicekID);

                    SqlBaglanti.BaglantiKontrol();
                    komut.ExecuteNonQuery();
                }
            }


        }
    }
}