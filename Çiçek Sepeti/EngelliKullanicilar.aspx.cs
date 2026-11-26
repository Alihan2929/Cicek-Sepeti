using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace Çiçek_Sepeti
{
    public partial class EngelliKullanicilar : System.Web.UI.Page
    {

        void Listele()
        {
            //Engelli kullanıcıları listeleyen kod

            SqlCommand komut = new SqlCommand("Select * from Kullanicilar where AktifMi=0", SqlBaglanti.baglan);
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

        protected void Button1_Click(object sender, EventArgs e)
        {

            //Engelli kullanıcıyı aktif yapan kod

            SqlCommand komut = new SqlCommand("Update Kullanicilar set AktifMi=1 where KullaniciID=@pid", SqlBaglanti.baglan);
            SqlBaglanti.BaglantiKontrol();

            komut.Parameters.AddWithValue("@pid", ((Button)sender).CommandArgument);
            komut.ExecuteNonQuery();

            Listele();
        }
    }
}