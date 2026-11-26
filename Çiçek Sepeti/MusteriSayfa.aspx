<%@ Page Title="" Language="C#" MasterPageFile="~/Layout1.Master" AutoEventWireup="true" EnableEventValidation="false" CodeBehind="MusteriSayfa.aspx.cs" Inherits="Çiçek_Sepeti.WebForm4" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainConcent" runat="server">

<form id="form1" runat="server">

<style>
body{font-family:Arial,sans-serif}

/* GRID */
.urunGrid{
    margin-top:20px;
}

/* KART */
.urunKart{
    width:270px;
    background:#fff;
    border-radius:18px;
    box-shadow:0 10px 30px rgba(0,0,0,.10);
    margin:14px;
    overflow:hidden;
    transition:.2s;
    position:relative;
}
.urunKart:hover{
    transform:translateY(-5px);
    box-shadow:0 18px 40px rgba(0,0,0,.15);
}

/* FAVORİ */
.favBtn{
    position:absolute;
    top:12px;
    right:12px;
    width:38px;
    height:38px;
    border-radius:50%;
    background:#fff;
    border:none;
    box-shadow:0 6px 16px rgba(0,0,0,.18);
    font-size:18px;
    cursor:pointer;
}
.favBtn:hover{color:#e91e63}

/* RESİM */
.urunResim{
    width:100%;
    height:220px;
    object-fit:cover;
}

/* İÇ */
.cardBody{
    padding:14px;
}

/* AD */
.urunAdi{
    font-size:18px;
    font-weight:900;
    color:#222;
}

/* PUAN */
.puan{
    margin-top:4px;
    font-size:13px;
    font-weight:800;
    color:#ffb300;
}

/* META */
.meta{
    display:flex;
    justify-content:space-between;
    align-items:center;
    margin-top:10px;
}
.fiyat{
    font-size:18px;
    font-weight:900;
    color:#e91e63;
}
.stok{
    font-size:12px;
    font-weight:800;
    color:#2e7d32;
    background:rgba(46,125,50,.12);
    padding:4px 10px;
    border-radius:999px;
}

/* AÇIKLAMA */
.aciklama{
    margin-top:10px;
    font-size:13px;
    color:#555;
    line-height:1.4;
    min-height:36px;
    overflow:hidden;
    display:-webkit-box;
    -webkit-line-clamp:2;
    -webkit-box-orient:vertical;
}

/* BUTONLAR */
.btnRow{
    display:flex;
    gap:8px;
    margin-top:14px;
}
.btnRow .btn{
    flex:1;
    border-radius:12px;
    font-weight:900;
    height:42px;
}

/* MOBİL */
@media(max-width:480px){
    .urunKart{width:100%}
}
</style>

<asp:DataList ID="DataList1" runat="server" RepeatColumns="4" CssClass="urunGrid">
<ItemTemplate>

<div class="urunKart">

    <!-- FAVORİ -->
    <asp:Button ID="btnFav" runat="server"
        CssClass="favBtn"
        Text="&#9825;"
        CommandArgument='<%# Eval("CicekID") %>'
        OnClick="Button2_Click"
        UseSubmitBehavior="false" />

    <!-- RESİM -->
    <asp:Image ID="Image1" runat="server"
        CssClass="urunResim"
        ImageUrl='<%# Eval("ResimYolu") %>' />

    <div class="cardBody">

        <!-- AD -->
        <div class="urunAdi">
            <%# Eval("CicekAdi") %>
        </div>

        <!-- PUAN -->
        <div class="puan">
            ★ 5 / <%# Eval("OrtalamaPuan") %>
        </div>

        <!-- FİYAT + STOK -->
        <div class="meta">
            <div class="fiyat">₺  <%# Eval("Fiyat", "{0:N2} ₺") %></div>
            <div class="stok">Stok: <%# Eval("StokAdedi") %></div>
        </div>

        <!-- AÇIKLAMA -->
        <div class="aciklama">
            <%# Eval("Aciklama") %>
        </div>

        <!-- BUTONLAR -->
        <div class="btnRow">
            <asp:Button ID="Button1" runat="server"
                CssClass="btn btn-success"
                Text="Sepete Ekle"
                CommandArgument='<%# Eval("CicekID") %>'
                OnClick="Button1_Click" />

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

</form>
</asp:Content>
