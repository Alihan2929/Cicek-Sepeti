<%@ Page Title="Ürün Yorumları" Language="C#" MasterPageFile="~/Layout1.Master" AutoEventWireup="true" CodeBehind="YorumlarıGör.aspx.cs" Inherits="Çiçek_Sepeti.YorumlarıGör" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainConcent" runat="server">

<form runat="server">

<style>
    body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background-color: #f8f9fa; }

    .yorumWrap { max-width: 900px; margin: 20px auto; padding: 0 15px; }

    /* ÜRÜN BİLGİ KARTI */
    .detayKart {
        background: #fff; border-radius: 20px; box-shadow: 0 10px 30px rgba(0,0,0,0.08);
        display: flex; overflow: hidden; margin-bottom: 30px; border: 1px solid #f0f0f0;
    }
    .detayResim { width: 300px; height: 300px; object-fit: cover; }
    .detayBody { padding: 25px; flex: 1; display: flex; flex-direction: column; justify-content: center; }
    .detayBaslik { font-size: 26px; font-weight: 900; color: #222; margin: 0; }
    .detayAciklama { font-size: 15px; color: #666; margin: 15px 0; }
    .detayFiyat { font-size: 22px; font-weight: 900; color: #e91e63; }

    /* YORUM KARTLARI */
    .yorumBaslik { font-weight: 900; font-size: 20px; margin-bottom: 20px; color: #333; }
    .yorumKart {
        background: #fff; padding: 20px; border-radius: 15px;
        margin-bottom: 15px; border: 1px solid #eee;
    }
    .puanRakam { 
        display: inline-block; padding: 5px 12px; background: #ffb300; 
        color: #fff; border-radius: 8px; font-weight: 900; margin-bottom: 10px; 
    }
    .yorumMetni { color: #444; font-size: 15px; margin-bottom: 10px; }
    .yorumTarih { color: #aaa; font-size: 12px; }
</style>

<div class="yorumWrap">

    <asp:DataList ID="DataList1" runat="server" Width="100%">
        <ItemTemplate>
            <div class="detayKart">
                <asp:Image runat="server" CssClass="detayResim" ImageUrl='<%# Eval("ResimYolu") %>' />
                <div class="detayBody">
                    <h2 class="detayBaslik"><%# Eval("CicekAdi") %></h2>
                    <p class="detayAciklama"><%# Eval("Aciklama") %></p>
                    <%-- Fiyat formatı 0,00 şeklinde güncellendi --%>
                    <div class="detayFiyat"><%# Eval("Fiyat", "{0:N2}") %> ₺</div>
                </div>
            </div>
        </ItemTemplate>
    </asp:DataList>

    <h3 class="yorumBaslik">💬 Ürün Yorumları</h3>

    <asp:Repeater ID="DataList2" runat="server">
        <ItemTemplate>
            <div class="yorumKart">
                <div class="puanRakam">
                    <%-- Puan gösterimi Puan / 5 olarak düzeltildi --%>
                    ⭐ 5 /  <%# Eval("Puan") %> 
                </div>

                <div class="yorumMetni">
                    <%# Eval("Yorum") %>
                </div>

                <div class="yorumTarih">
                    Tarih: <%# Eval("YorumTarihi", "{0:dd.MM.yyyy}") %>
                </div>
            </div>
        </ItemTemplate>
    </asp:Repeater>

</div>

</form>
</asp:Content>