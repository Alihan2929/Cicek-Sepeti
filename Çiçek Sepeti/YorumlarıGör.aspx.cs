using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace Çiçek_Sepeti
{
    public partial class YorumlarıGör : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            int cicekID = Convert.ToInt32(Request.QueryString["id"]);

            // ÜRÜN
            SqlCommand komut = new SqlCommand("Select * from Cicekler where CicekID=@pid", SqlBaglanti.baglan);
            komut.Parameters.AddWithValue("@pid", cicekID);
            SqlBaglanti.BaglantiKontrol();
            SqlDataReader dr = komut.ExecuteReader();
            DataList1.DataSource = dr;
            DataList1.DataBind();
            SqlBaglanti.baglan.Close();
            dr.Close();

            // YORUMLAR
            SqlCommand komut2 = new SqlCommand("Select * from Yorumlar where CicekID=@pid", SqlBaglanti.baglan);
            komut2.Parameters.AddWithValue("@pid", cicekID);
            SqlBaglanti.BaglantiKontrol();
            SqlDataReader dr2 = komut2.ExecuteReader();
            DataList2.DataSource = dr2;
            DataList2.DataBind();
            SqlBaglanti.baglan.Close();
            dr2.Close();


        }
    }
}