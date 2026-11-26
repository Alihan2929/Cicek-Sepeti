<%@ Page Title="İndirim Uygula" Language="C#" MasterPageFile="~/Layout2.Master" AutoEventWireup="true" CodeBehind="İndirimUygula.aspx.cs" Inherits="Çiçek_Sepeti.İndirimUygula" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainConcent" runat="server">

<form id="form1" runat="server">

<style>
    body { background-color: #f4f7f6; font-family: 'Segoe UI', sans-serif; }

    .indirimContainer {
        max-width: 600px;
        margin: 50px auto;
        padding: 0 15px;
    }

    .indirimKart {
        background: #fff;
        padding: 35px;
        border-radius: 20px;
        box-shadow: 0 15px 35px rgba(0,0,0,0.1);
        border-top: 6px solid #e91e63;
    }

    .formBaslik {
        font-size: 24px;
        font-weight: 900;
        color: #333;
        margin-bottom: 10px;
        text-align: center;
    }

    .formAltBaslik {
        font-size: 14px;
        color: #777;
        text-align: center;
        margin-bottom: 30px;
    }

    .inputGrup {
        margin-bottom: 25px;
    }

    .inputGrup label {
        display: block;
        font-weight: 700;
        font-size: 13px;
        color: #555;
        margin-bottom: 8px;
        text-transform: uppercase;
    }

    /* DropDownList ve TextBox için ortak stil */
    .modernInput {
        width: 100%;
        height: 45px;
        padding: 10px 15px;
        border-radius: 12px;
        border: 2px solid #eee;
        outline: none;
        transition: 0.3s;
        font-weight: 600;
        background-color: #fff;
    }

    .modernInput:focus {
        border-color: #e91e63;
        box-shadow: 0 0 10px rgba(233, 30, 99, 0.1);
    }

    .btnGuncelle {
        width: 100%;
        height: 50px;
        background-color: #28a745;
        color: #fff;
        border: none;
        border-radius: 12px;
        font-size: 16px;
        font-weight: 800;
        text-transform: uppercase;
        cursor: pointer;
        transition: 0.3s;
        margin-top: 10px;
    }

    .btnGuncelle:hover {
        background-color: #218838;
        transform: translateY(-2px);
        box-shadow: 0 5px 15px rgba(40, 167, 69, 0.3);
    }
</style>

<div class="indirimContainer">
    <div class="indirimKart">
        
        <div class="formBaslik">🏷️ İndirim Tanımla</div>
        <div class="formAltBaslik">Listeden çiçeği seçin ve yeni fiyatını belirleyin.</div>

        <div class="inputGrup">
            <label>İndirim Uygulanacak Çiçek</label>
            <asp:DropDownList ID="ddl_Cicekler" runat="server" CssClass="modernInput">
            </asp:DropDownList>
        </div>

        <div class="inputGrup">
            <label>İndirim Yüzdesi (%)</label>
            <asp:TextBox ID="txt_Fiyat" runat="server" CssClass="modernInput" placeholder="Örn: 50"></asp:TextBox>
        </div>

        <asp:Button CssClass="btnGuncelle" ID="Button1" runat="server" 
            Text="İndirimi Uygula" OnClick="Button1_Click" />

    </div>
</div>

</form>

</asp:Content>