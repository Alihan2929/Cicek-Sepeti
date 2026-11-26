using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Reflection.Emit;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Çiçek_Sepeti
{
    public partial class WebForm2 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click1(object sender, EventArgs e)
        {

            // Giriş kontrolü yapan kod

            SqlCommand komut = new SqlCommand("Select * from Kullanicilar WHERE Email=@pmail and Sifre=@ppass and AktifMi=1", SqlBaglanti.baglan);

            SqlBaglanti.BaglantiKontrol();

            komut.Parameters.AddWithValue("@pmail", txt_Email.Text);
            komut.Parameters.AddWithValue("@ppass", txt_Sifre.Text);

            DataTable dt = new DataTable();

            SqlDataAdapter da = new SqlDataAdapter(komut);

            da.Fill(dt);

           
                if (dt.Rows.Count > 0)
                {
                    Session["KullaniciID"] = dt.Rows[0]["KullaniciID"].ToString();
                    string rol = dt.Rows[0]["Rol"].ToString();

                    if (rol == "admin")
                    {
                        Response.Redirect("AdminSayfa.aspx");
                    }
                    else if (rol == "musteri")
                    {
                        Response.Redirect("MusteriSayfa.aspx");
                    }
                    else
                    {
                        Response.Write("Rol tanımsız!");
                    }
                }
                else
                {
                    Label1.Text = "Geçersiz Email veya Şifre";
                }

        }
    }
}
