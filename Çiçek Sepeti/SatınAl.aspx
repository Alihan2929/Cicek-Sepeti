<%@ Page Title="" Language="C#" MasterPageFile="~/Layout1.Master" AutoEventWireup="true" CodeBehind="SatınAl.aspx.cs" Inherits="Çiçek_Sepeti.SatınAl" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainConcent" runat="server">

<form id="form1" runat="server">

<style>
body{font-family:Arial,sans-serif}

/* GENEL */
.checkoutWrap{padding:20px 0 40px}
.pageHeader{
    width:1100px;max-width:100%;margin:0 auto 14px;
    padding:16px 18px;border-radius:18px;background:#fff;
    box-shadow:0 12px 34px rgba(0,0,0,.1);
    display:flex;justify-content:space-between;align-items:center;gap:12px
}
.pageTitle{font-size:20px;font-weight:900}
.pageSub{font-size:12px;color:#777}
.secureBadge{
    padding:8px 14px;border-radius:999px;
    background:rgba(76,175,80,.12);
    color:#2e7d32;font-weight:900;font-size:12px;white-space:nowrap
}

/* GRID */
.grid{
    width:1100px;max-width:100%;margin:0 auto;
    display:grid;grid-template-columns: 1fr 420px;gap:16px;
}
.card{
    background:#fff;border-radius:18px;
    box-shadow:0 12px 34px rgba(0,0,0,.1);
    padding:16px
}
.cardTitle{font-weight:900;margin-bottom:10px}

/* INPUT */
.fieldLabel{font-weight:900;font-size:12px;margin-top:10px;display:block}
.form-control{
    width:100%;height:44px;border-radius:14px;
    border:1px solid rgba(0,0,0,.15)
}
textarea.form-control{height:92px;resize:none}
#Button1{margin-top:16px;width:100%;height:46px;font-weight:900;border-radius:14px}

/* SAĞ */
.rightCol{position:sticky;top:90px}
.productList{
    background:#fff;border-radius:18px;
    box-shadow:0 12px 34px rgba(0,0,0,.1);
    overflow:hidden;
}
.productListHeader{
    padding:14px;
    border-bottom:1px solid rgba(0,0,0,.06);
}
.productListHeader .t{font-weight:900}
.productListHeader .s{font-size:12px;color:#777}

.productScroll{
    max-height:520px;
    overflow:auto;
    padding:12px
}

/* ÜRÜN */
.productBox{
    padding:12px;border-radius:16px;
    background:#fff;
    border:1px solid rgba(0,0,0,.06);
    box-shadow:0 10px 24px rgba(0,0,0,.06);
    margin-bottom:12px;
}
.productName{font-weight:900}
.productBox img{
    width:100%!important;height:150px!important;
    object-fit:cover;border-radius:14px;margin:10px 0
}
.productDesc{font-size:12px;color:#666}
.metaRow{display:flex;justify-content:space-between;margin-top:10px}
.badgeP{
    padding:6px 12px;border-radius:999px;font-weight:900;font-size:12px
}
.stok{background:rgba(46,125,50,.12);color:#2e7d32}
.fiyat{background:rgba(233,30,99,.15);color:#c2185b}

/* ADET */
.qtyRow{
    margin-top:10px;
    display:flex;
    align-items:center;
    justify-content:space-between;
    gap:10px;
}
.qtyWrap{
    display:flex;align-items:center;gap:8px;
    background:rgba(0,0,0,.03);
    border:1px solid rgba(0,0,0,.06);
    padding:8px 10px;border-radius:14px
}
.qtyInput{
    width:80px;height:36px;
    border-radius:12px;border:1px solid rgba(0,0,0,.15);
    font-weight:900
}

/* SEPETTEN ÇIKAR BUTONU */
.removeBtn{
    height:36px;
    padding:0 14px;
    border-radius:12px;
    border:1px solid rgba(220,53,69,.35);
    background:rgba(220,53,69,.1);
    color:#b02a37;
    font-weight:900;
    font-size:12px;
}

/* TOPLAM */
.totalBar{
    padding:12px 14px;
    border-top:1px solid rgba(0,0,0,.06);
    display:flex;justify-content:space-between
}
.totalPill{
    padding:8px 14px;border-radius:999px;
    background:linear-gradient(135deg, rgba(233,30,99,.15), rgba(0,188,212,.12));
    font-weight:900;color:#c2185b
}

@media(max-width:1050px){
    .grid{grid-template-columns:1fr}
    .rightCol{position:static}
}
    .red {
        color:red;
    }
</style>
   <asp:Label CssClass="red" ID="lbl_Uyari" runat="server" Text=""></asp:Label>
<div class="checkoutWrap">

<div class="pageHeader">
    <div>
        <div class="pageTitle">Satın Alma</div>
        <div class="pageSub">Ürün adedini ürünün altından seç</div>
    </div>
    <div class="secureBadge">Güvenli Ödeme</div>
</div>

<div class="grid">

<!-- SOL -->
<div class="card">
    <div class="cardTitle">👤 Alıcı Bilgileri</div>

    <span class="fieldLabel">Ad Soyad</span>
    <asp:TextBox ID="txt_AdSoyad" runat="server" CssClass="form-control"></asp:TextBox>

    <span class="fieldLabel">Telefon</span>
    <asp:TextBox ID="txt_Telefon" runat="server" CssClass="form-control"></asp:TextBox>

    <span class="fieldLabel">Adres</span>
    <asp:TextBox ID="txt_Adres" runat="server" CssClass="form-control" TextMode="MultiLine"></asp:TextBox>

    <span class="fieldLabel">Şehir</span>
    <asp:DropDownList ID="txt_Sehir" runat="server" CssClass="form-control">
        <asp:ListItem>İstanbul</asp:ListItem>
        <asp:ListItem>Ankara</asp:ListItem>
        <asp:ListItem>İzmir</asp:ListItem>
    </asp:DropDownList>

    <asp:Button ID="Button1" runat="server" CssClass="btn btn-success" Text="Satın Al" OnClick="Button1_Click" />
</div>

<!-- SAĞ -->
<div class="rightCol">
<div class="productList">

<div class="productListHeader">
    <div class="t">🛍 Sepet Ürünleri</div>
    <div class="s">Her ürün için adet seç</div>
</div>

<div class="productScroll">
<asp:DataList ID="DataList1" runat="server" DataKeyField="CicekID">
<ItemTemplate>

<div class="productBox">

    <div class="productName"><%# Eval("CicekAdi") %></div>

    <asp:Image runat="server" ImageUrl='<%# Eval("ResimYolu") %>' />

    <div class="productDesc"><%# Eval("Aciklama") %></div>

    <div class="metaRow">
        <span class="badgeP stok">Stok: <%# Eval("StokAdedi") %></span>
        <span class="badgeP fiyat">₺ <%# Eval("Fiyat") %></span>
    </div>

    <div class="qtyRow">
        <div class="qtyWrap">
            Adet
            <asp:TextBox ID="lbl_UrunAdet" runat="server" CssClass="qtyInput" Text=></asp:TextBox>

        </div>

        <!-- ✅ BUTTON HALİ -->
        <asp:Button ID="btnSepettenCikar" runat="server"
            CssClass="removeBtn"
            Text="Sepetten Çıkar" OnClick="btnSepettenCikar_Click" CommandArgument='<%#Eval("CicekID") %>' />
    </div>

</div>

</ItemTemplate>
</asp:DataList>
</div>

<div class="totalBar">
    <div>Ödenecek Tutar</div>
    <div class="totalPill">
        ₺ <asp:Label ID="lbl_OdenecekTutar" runat="server" Text="0"></asp:Label>
    </div>
</div>

</div>
</div>

</div>
</div>

</form>
</asp:Content>
