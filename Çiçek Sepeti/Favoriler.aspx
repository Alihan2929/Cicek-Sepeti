<%@ Page Title="Favorilerim" Language="C#" MasterPageFile="~/Layout1.Master" EnableEventValidation="false" AutoEventWireup="true" CodeBehind="Favoriler.aspx.cs" Inherits="Çiçek_Sepeti.Sepet" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainConcent" runat="server">

<form id="form1" runat="server">

<style>
    body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background-color: #f8f9fa; }

    /* GRID KONTEYNER */
    .urunGrid {
        width: 100%;
        margin-top: 20px;
    }

    /* MODERN FAVORİ KARTI */
    .favoriKart {
        width: 270px;
        background: #fff;
        border-radius: 20px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.06);
        margin: 15px;
        overflow: hidden;
        transition: all 0.3s ease;
        border: 1px solid #f0f0f0;
        display: flex;
        flex-direction: column;
        height: 440px; /* Kart boylarını eşitlemek için */
    }

    .favoriKart:hover {
        transform: translateY(-8px);
        box-shadow: 0 15px 35px rgba(0,0,0,0.12);
    }

    /* RESİM ALANI */
    .urunResim {
        width: 100%;
        height: 180px;
        object-fit: cover;
        border-bottom: 1px solid #f8f9fa;
    }

    /* İÇERİK ALANI */
    .cardBody {
        padding: 18px;
        flex-grow: 1;
        display: flex;
        flex-direction: column;
    }

    .urunAdi {
        font-size: 18px;
        font-weight: 800;
        color: #222;
        margin-bottom: 8px;
        height: 24px;
        overflow: hidden;
        display: block;
    }

    .fiyat {
        font-size: 20px;
        font-weight: 900;
        color: #e91e63; /* Çiçeksepeti Pembesi */
        margin-bottom: 10px;
    }

    .aciklama {
        font-size: 13px;
        color: #666;
        line-height: 1.4;
        height: 38px;
        overflow: hidden;
        display: -webkit-box;
        -webkit-line-clamp: 2;
        -webkit-box-orient: vertical;
        margin-bottom: 15px;
    }

    /* BUTONLAR */
    .btnRow {
        margin-top: auto; /* Butonları en alta yaslar */
        display: flex;
        flex-direction: column;
        gap: 8px;
    }

    .btn-fav-kaldir {
        background: #fff1f2;
        color: #e11d48;
        border: 1px solid #ffe4e6;
        font-weight: 700;
        border-radius: 12px;
        height: 38px;
        font-size: 13px;
        transition: 0.2s;
    }

    .btn-fav-kaldir:hover {
        background: #e11d48;
        color: #fff;
    }

    .btn-sepete-ekle {
        border-radius: 12px;
        font-weight: 800;
        height: 42px;
        font-size: 14px;
        box-shadow: 0 4px 12px rgba(0,188,212,0.2);
    }

    /* MOBİL UYUM */
    @media(max-width:480px) {
        .favoriKart { width: 100%; margin: 10px 0; height: auto; }
    }
</style>

<div class="container" style="padding-bottom: 50px;">
    <h2 style="font-weight: 900; color: #333; margin: 30px 15px 10px 15px;">❤️ Favorilerim</h2>
    <p style="color: #777; margin: 0 15px 30px 15px;">Beğendiğin çiçekleri burada saklayabilirsin.</p>

    <asp:DataList ID="DataList1" runat="server" RepeatColumns="4" CssClass="urunGrid">
        <ItemTemplate>
            <div class="favoriKart">
                <asp:Image ID="Image1" runat="server" 
                    CssClass="urunResim" 
                    ImageUrl='<%# Eval("ResimYolu") %>' />

                <div class="cardBody">
                    <asp:Label CssClass="urunAdi" ID="Label1" runat="server" Text='<%# Eval("CicekAdi") %>'></asp:Label>
                    
                    <div class="fiyat">
                        ₺ <%# Eval("Fiyat", "{0:N2}") %>
                    </div>

                    <div class="aciklama">
                        <%# Eval("Aciklama") %>
                    </div>

                    <div class="btnRow">
                        <asp:Button CssClass="btn btn-fav-kaldir" 
                            ID="Button1" runat="server" 
                            Text="✕ Favorilerden Kaldır" 
                            CommandArgument='<%# Eval("CicekID") %>' 
                            OnClick="Button1_Click" />

                        <asp:Button CssClass="btn btn-info btn-sepete-ekle" 
                            ID="Button2" runat="server" 
                            Text="🛒 Sepete Ekle" 
                            CommandArgument='<%# Eval("CicekID") %>' 
                            OnClick="Button2_Click" />
                    </div>
                </div>
            </div>
        </ItemTemplate>
    </asp:DataList>
</div>

</form>

</asp:Content>