using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace Çiçek_Sepeti
{
    public partial class SatisOnay : System.Web.UI.Page
    {
        void Listele()
        {
            SqlCommand komut = new SqlCommand("Select * from Cicekler where AktifMi=0 and StokAdedi>0", SqlBaglanti.baglan);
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
         
                SqlCommand komut = new SqlCommand("Update Cicekler set AktifMi=1 where CicekID=@pcicekid", SqlBaglanti.baglan);
                SqlBaglanti.BaglantiKontrol();
                komut.Parameters.AddWithValue("@pcicekid", ((Button)sender).CommandArgument);
                komut.ExecuteNonQuery();
                Listele();
        }

    }
}