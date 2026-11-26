using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace Çiçek_Sepeti
{
    public partial class AdminCicek : System.Web.UI.Page
    {
        void Listele()
        {
            SqlBaglanti.BaglantiKontrol();
            SqlCommand komut = new SqlCommand("Select * From Cicekler where AktifMi=1 and StokAdedi>0", SqlBaglanti.baglan);
            SqlDataReader dr = komut.ExecuteReader();
            DataList1.DataSource = dr;
            DataList1.DataBind();
            SqlBaglanti.baglan.Close();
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
            int cicekID = Convert.ToInt32(((Button)sender).CommandArgument);
            SqlCommand komut = new SqlCommand("sp_CicekPasifYap", SqlBaglanti.baglan);
            SqlBaglanti.BaglantiKontrol();
            komut.CommandType = System.Data.CommandType.StoredProcedure;
            komut.Parameters.AddWithValue("@CicekID", cicekID);
            komut.ExecuteNonQuery();
            Listele();
        }
    }
}