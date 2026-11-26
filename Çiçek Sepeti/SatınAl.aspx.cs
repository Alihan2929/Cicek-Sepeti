using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace Çiçek_Sepeti
{
    public partial class SatınAl : System.Web.UI.Page
    {
        void Listele()
        {
            int kullaniciid = Convert.ToInt32(Session["KullaniciID"]);

            SqlCommand komut = new SqlCommand(
                "SELECT s.CicekID, s.Fiyat, c.ResimYolu, c.Aciklama, c.StokAdedi, c.CicekAdi " +
                "FROM Sepet s JOIN Cicekler c ON s.CicekID = c.CicekID " +
                "WHERE s.KullaniciID = @pid",
                SqlBaglanti.baglan
            );

            SqlBaglanti.BaglantiKontrol();
            komut.Parameters.AddWithValue("@pid", kullaniciid);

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

            int kullaniciID = Convert.ToInt32(Session["KullaniciID"]);

            SqlCommand toplamKomut = new SqlCommand(
                "SELECT dbo.fn_SepetToplam(@pid)",
                SqlBaglanti.baglan
            );

            SqlBaglanti.BaglantiKontrol();
            toplamKomut.Parameters.AddWithValue("@pid", kullaniciID);

            lbl_OdenecekTutar.Text = Convert.ToString(toplamKomut.ExecuteScalar());
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            int kullaniciID = Convert.ToInt32(Session["KullaniciID"]);
            SqlBaglanti.BaglantiKontrol();

            if (txt_AdSoyad.Text == "" || txt_Telefon.Text == "" || txt_Sehir.Text == "" || txt_Adres.Text == "")
            {
                lbl_Uyari.Text = "Bütün alanları doldurun";
                return;
            }

            try
            {
                foreach (DataListItem item in DataList1.Items)
                {
                    TextBox txtAdet = (TextBox)item.FindControl("lbl_UrunAdet");
                    if (txtAdet == null) continue;

                    int adet = Convert.ToInt32(txtAdet.Text);
                    int cicekID = Convert.ToInt32(DataList1.DataKeys[item.ItemIndex]);

                    // Ürünün sepet fiyatını çek
                    SqlCommand fiyatKomut = new SqlCommand(
                        "SELECT Fiyat FROM Sepet WHERE KullaniciID=@kid AND CicekID=@cid",
                        SqlBaglanti.baglan
                    );

                    fiyatKomut.Parameters.AddWithValue("@kid", kullaniciID);
                    fiyatKomut.Parameters.AddWithValue("@cid", cicekID);

                    decimal fiyat = Convert.ToDecimal(fiyatKomut.ExecuteScalar());

                    SqlCommand komut = new SqlCommand(
                        "INSERT INTO Siparis (KullaniciID, CicekID, AdSoyad, Telefon, Sehir, Adres, Durum, Adet, SiparisTarihi, Tutar) " +
                        "VALUES (@kid,@cid,@ad,@tel,@seh,@adr,'Onaylandı',@adet,@tarih,@tutar)",
                        SqlBaglanti.baglan
                    );

                    komut.Parameters.AddWithValue("@kid", kullaniciID);
                    komut.Parameters.AddWithValue("@cid", cicekID);
                    komut.Parameters.AddWithValue("@ad", txt_AdSoyad.Text);
                    komut.Parameters.AddWithValue("@tel", txt_Telefon.Text);
                    komut.Parameters.AddWithValue("@seh", txt_Sehir.Text);
                    komut.Parameters.AddWithValue("@adr", txt_Adres.Text);
                    komut.Parameters.AddWithValue("@adet", adet);
                    komut.Parameters.AddWithValue("@tarih", DateTime.Now);
                    komut.Parameters.AddWithValue("@tutar", fiyat * adet);

                    komut.ExecuteNonQuery();
                }
            }
            catch
            {
                lbl_Uyari.Text = "Stoktan fazlasını alamazsınız!";
                return;
            }

            // Sepeti temizle
            SqlCommand silKomut = new SqlCommand(
                "DELETE FROM Sepet WHERE KullaniciID=@pid",
                SqlBaglanti.baglan
            );
            silKomut.Parameters.AddWithValue("@pid", kullaniciID);
            silKomut.ExecuteNonQuery();

            Listele();
        }

        protected void btnSepettenCikar_Click(object sender, EventArgs e)
        {
            int cicekID = Convert.ToInt32(((Button)sender).CommandArgument);

            SqlCommand komut = new SqlCommand("sp_SepettenCikar", SqlBaglanti.baglan);
            komut.CommandType = System.Data.CommandType.StoredProcedure;

            SqlBaglanti.BaglantiKontrol();
            komut.Parameters.AddWithValue("@CicekID", cicekID);
            komut.ExecuteNonQuery();

            Listele();
        }
    }
}
