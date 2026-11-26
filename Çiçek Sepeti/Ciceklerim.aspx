<%@ Page Title="Çiçeklerim" Language="C#" MasterPageFile="~/Layout1.Master" AutoEventWireup="true" EnableEventValidation="false" CodeBehind="Ciceklerim.aspx.cs" Inherits="Çiçek_Sepeti.Ciceklerim"%>

<asp:Content ID="Content1" ContentPlaceHolderID="MainConcent" runat="server">

<form id="form1" runat="server">

<style>
    body { background-color: #f4f6f8; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }

    .sayfaKutu {
        max-width: 1200px;
        margin: 30px auto;
        padding: 20px;
    }

    .sayfaBaslik {
        font-size: 24px;
        font-weight: 800;
        color: #333;
        margin-bottom: 20px;
        padding-left: 10px;
        border-left: 5px solid #e91e63;
    }

    .urunListe {
        display: flex;
        flex-wrap: wrap;
        gap: 20px;
    }

    /* KART YAPISI */
    .urunKart {
        width: 270px;
        background: #fff;
        border-radius: 15px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.08);
        overflow: hidden;
        display: flex;
        flex-direction: column;
        transition: 0.3s;
    }

    .urunKart:hover { transform: translateY(-5px); box-shadow: 0 8px 25px rgba(0,0,0,0.15); }

    .urunResim { width: 100%; height: 180px; object-fit: cover; }

    .cardContent { padding: 15px; }

    .urunAdi { font-size: 17px; font-weight: 700; color: #222; margin-bottom: 5px; }
    .urunAciklama { font-size: 13px; color: #777; height: 38px; overflow: hidden; margin-bottom: 10px; }

    .fiyatStok {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 15px;
    }
    .fiyat { color: #e91e63; font-size: 18px; font-weight: 800; }
    .stok { font-size: 11px; color: #28a745; font-weight: 700; background: #e8f5e9; padding: 3px 8px; border-radius: 5px; }

    /* İŞLEM ALANI */
    .islemAlani {
        background: #fafafa;
        padding: 15px;
        border-top: 1px solid #eee;
    }

    .stokGuncelle {
        display: flex;
        gap: 5px;
        margin-bottom: 10px;
    }

    .adetInput {
        width: 50px;
        border: 1px solid #ddd;
        border-radius: 8px;
        text-align: center;
        font-weight: 700;
    }

    .btn-stok {
        flex: 1;
        background: #28a745;
        color: #fff;
        border: none;
        padding: 8px;
        border-radius: 8px;
        font-weight: 700;
        font-size: 12px;
        cursor: pointer;
    }

    .btn-kaldir {
        width: 100%;
        background: #fff;
        color: #dc3545;
        border: 1px solid #dc3545;
        padding: 8px;
        border-radius: 8px;
        font-weight: 700;
        font-size: 12px;
        cursor: pointer;
        transition: 0.2s;
    }
    .btn-kaldir:hover { background: #dc3545; color: #fff; }
    .red{
        color:red; }
    }
</style>

<div class="sayfaKutu">
    <div class="sayfaBaslik">🌸 Satıştaki Çiçeklerim</div>

    <asp:DataList ID="DataList1" runat="server" RepeatLayout="Flow">
        <HeaderTemplate><div class="urunListe"></HeaderTemplate>
        <ItemTemplate>
            <div class="urunKart">
                <asp:Image ID="Image1" runat="server" CssClass="urunResim" ImageUrl='<%# Eval("ResimYolu") %>' />
                
                <div class="cardContent">
                    <div class="urunAdi"><%# Eval("CicekAdi") %></div>
                    <div class="urunAciklama"><%# Eval("Aciklama") %></div>
                    <div class="fiyatStok">
                        <span class="fiyat"><%# Eval("Fiyat", "{0:N2} ₺") %></span>
                        <span class="stok">STOK: <%# Eval("StokAdedi") %></span>
                    </div>
                </div>

                <div class="islemAlani">
                    <div class="stokGuncelle">
                        <asp:TextBox ID="txt_adet" runat="server" CssClass="adetInput" TextMode="Number" placeholder="0"></asp:TextBox>
                        <asp:Button ID="Button1" runat="server" Text="Stoğu Güncelle" CssClass="btn-stok" OnClick="Button1_Click" CommandArgument='<%#Eval("CicekID") %>' />
                    </div>
                    
                </div>
            </div>
        </ItemTemplate>
        <FooterTemplate></div></FooterTemplate>
    </asp:DataList>
    <asp:Label CssClass="red" ID="lbl_Uyari" runat="server" Text=""></asp:Label>
</div>

</form>
</asp:Content>