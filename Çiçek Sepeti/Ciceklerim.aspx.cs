using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace Çiçek_Sepeti
{
    public partial class Ciceklerim : System.Web.UI.Page
    {
        void Listele() {

            // Kullanıcının satıştaki çiçeklerini listeleme

            int kullaniciID = Convert.ToInt32(Session["KullaniciID"]);
            int pid = Convert.ToInt32(Request.QueryString["CicekID"]);
            SqlCommand komut = new SqlCommand("Select * From Cicekler where KullaniciID=@pid ", SqlBaglanti.baglan);

            SqlBaglanti.BaglantiKontrol();
            komut.Parameters.AddWithValue("@pid", kullaniciID);
            SqlDataReader dr = komut.ExecuteReader();
            DataList1.DataSource = dr;
            DataList1.DataBind();
            dr.Close();
        }
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) {
                Listele();
            }


        }

        protected void Button1_Click(object sender, EventArgs e)
        {

            // Kişinin stok arttırma işlemi

            try
            {
                Button btn = (Button)sender;
                DataListItem item = (DataListItem)btn.NamingContainer;

                TextBox txt = (TextBox)item.FindControl("txt_adet");
                int adet = Convert.ToInt32(txt.Text);

                int cicekId = Convert.ToInt32(btn.CommandArgument);

                // burada stok arttırma işlemini yap
                SqlCommand komut = new SqlCommand("Update Cicekler set StokAdedi=@padet where CicekID=@pid", SqlBaglanti.baglan);
                SqlBaglanti.BaglantiKontrol();
                komut.Parameters.AddWithValue("@padet", adet);
                komut.Parameters.AddWithValue("@pid", cicekId);
                komut.ExecuteNonQuery();
                Listele();
            } catch {
            lbl_Uyari.Text= "Stoğu - değerle güncelleyemezsiniz";
            }
            
        }

    }
}