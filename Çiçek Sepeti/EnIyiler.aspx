<%@ Page Title="Haftanın En İyileri" Language="C#" MasterPageFile="~/Layout1.Master" AutoEventWireup="true" EnableEventValidation="false" CodeBehind="EnIyiler.aspx.cs" Inherits="Çiçek_Sepeti.EnIyiler" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainConcent" runat="server">

<form id="form1" runat="server">

<style>
body{font-family:'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background-color:#f8f9fa;}

/* SAYFA BAŞLIĞI */
.sayfaHeader {
    text-align: center;
    padding: 30px 0;
}
.sayfaHeader h2 {
    font-weight: 900;
    color: #333;
    margin-bottom: 5px;
}
.sayfaHeader p {
    color: #777;
    font-size: 14px;
}

/* GRID */
.urunGrid{
    margin-top:10px;
}

/* KART TASARIMI */
.urunKart{
    width:270px;
    background:#fff;
    border-radius:18px;
    box-shadow:0 10px 30px rgba(0,0,0,.08);
    margin:14px;
    overflow:hidden;
    transition:.3s;
    position:relative;
    border: 1px solid #eee;
}
.urunKart:hover{
    transform:translateY(-8px);
    box-shadow:0 15px 35px rgba(0,0,0,.12);
}

/* FAVORİ BUTONU */
.favBtn{
    position:absolute;
    top:12px;
    right:12px;
    width:38px;
    height:38px;
    border-radius:50%;
    background:rgba(255, 255, 255, 0.9);
    border:none;
    box-shadow:0 4px 10px rgba(0,0,0,.15);
    font-size:18px;
    cursor:pointer;
    z-index: 10;
    transition: .2s;
}
.favBtn:hover{
    color:#e91e63;
    transform: scale(1.1);
}

/* RESİM */
.urunResim{
    width:100%;
    height:220px;
    object-fit:cover;
}

/* İÇERİK ALANI */
.cardBody{
    padding:16px;
}

/* ÜRÜN ADI */
.urunAdi{
    font-size:17px;
    font-weight:800;
    color:#222;
    height: 22px;
    overflow: hidden;
}

/* PUAN ALANI */
.puan{
    margin-top:6px;
    font-size:13px;
    font-weight:800;
    color:#ffb300;
    display: flex;
    align-items: center;
    gap: 4px;
}

/* META (STOK BİLGİSİ) */
.meta{
    margin-top:12px;
}
.stok{
    font-size:11px;
    font-weight:800;
    color:#2e7d32;
    background:rgba(46,125,50,.1);
    padding:4px 10px;
    border-radius:999px;
    display: inline-block;
}

/* AÇIKLAMA */
.aciklama{
    margin-top:12px;
    font-size:13px;
    color:#666;
    line-height:1.4;
    height:36px;
    overflow:hidden;
    display:-webkit-box;
    -webkit-line-clamp:2;
    -webkit-box-orient:vertical;
}

/* BUTONLAR */
.btnRow{
    display:flex;
    gap:8px;
    margin-top:18px;
}
.btnRow .btn{
    flex:1;
    border-radius:12px;
    font-weight:900;
    height:40px;
    font-size: 12px;
    transition: .2s;
}

/* MOBİL UYUM */
@media(max-width:480px){
    .urunKart{width:100%; margin: 10px 0;}
}
</style>

<div class="container">
    <div class="sayfaHeader">
        <h2>🏆 Haftanın En İyileri</h2>
        <p>En yüksek puan alan ve en çok tercih edilen çiçeklerimiz</p>
    </div>

    <asp:DataList ID="DataList1" runat="server" RepeatColumns="4" CssClass="urunGrid">
        <ItemTemplate>
            <div class="urunKart">
                
                <asp:Button ID="btnFav" runat="server"
                    CssClass="favBtn"
                    Text="&#9825;"
                    ToolTip="Favorilere Ekle"
                    CommandArgument='<%# Eval("CicekID") %>'
                    OnClick="Button1_Click"
                    UseSubmitBehavior="false" />

                <asp:Image ID="Image1" runat="server"
                    CssClass="urunResim"
                    ImageUrl='<%# Eval("ResimYolu") %>' />

                <div class="cardBody">
                    <div class="urunAdi">
                        <%# Eval("CicekAdi") %>
                    </div>

                    <div class="puan">
                        ⭐ <%# Eval("OrtalamaPuan") %> / 5
                    </div>

                    <div class="meta">
                        <div class="stok">STOK: <%# Eval("StokAdedi") %></div>
                    </div>

                    <div class="aciklama">
                        <%# Eval("Aciklama") %>
                    </div>

                    <div class="btnRow">
                        <asp:Button ID="Button2" runat="server"
                            CssClass="btn btn-success"
                            Text="Sepete Ekle"
                            CommandArgument='<%# Eval("CicekID") %>'
                            OnClick="Button2_Click" />

                        <asp:Button ID="Button3" runat="server"
                            CssClass="btn btn-outline-info"
                            Text="Yorumlar"
                            CommandArgument='<%# Eval("CicekID") %>'
                            OnClick="Button3_Click" />
                    </div>
                </div>
            </div>
        </ItemTemplate>
    </asp:DataList>
</div>

</form>
</asp:Content>