using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace Çiçek_Sepeti
{
    public partial class EnCokSatanlar : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // En çok satan çiçekleri listeleyen kod

            SqlCommand komut = new SqlCommand("Select * from dbo.View_EnCoksatanlar", SqlBaglanti.baglan);
            SqlBaglanti.BaglantiKontrol();
            SqlDataReader dr = komut.ExecuteReader();
            DataList1.DataSource = dr;
            DataList1.DataBind();
            dr.Close();
        }
    }
}