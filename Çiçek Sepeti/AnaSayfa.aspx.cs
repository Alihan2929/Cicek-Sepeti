using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace Çiçek_Sepeti
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            //Tüm aktif çiçekleri ve ortalama puanlarını getiren kod

            SqlCommand komut = new SqlCommand("SELECT c.CicekID, c.CicekAdi, c.ResimYolu, c.Fiyat, c.Aciklama, c.StokAdedi, dbo.fn_OrtalamaPuan(c.CicekID) AS OrtalamaPuan FROM Cicekler c LEFT JOIN Yorumlar y ON c.CicekID = y.CicekID WHERE c.AktifMi = 1 GROUP BY c.CicekID, c.CicekAdi, c.ResimYolu, c.Fiyat, c.Aciklama, c.StokAdedi", SqlBaglanti.baglan);
            SqlBaglanti.BaglantiKontrol();
            SqlDataReader dr = komut.ExecuteReader();
            DataList1.DataSource = dr;
            DataList1.DataBind();
            dr.Close();

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (Session["KullaniciID"] == null)
            {
                Response.Redirect("GirisYap.aspx");
                return;
            }
        }

    }
}