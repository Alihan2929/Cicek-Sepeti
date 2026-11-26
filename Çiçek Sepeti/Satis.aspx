<%@ Page Title="" Language="C#" MasterPageFile="~/Layout1.Master" AutoEventWireup="true" CodeBehind="Satis.aspx.cs" Inherits="Çiçek_Sepeti.Satis" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainConcent" runat="server">

    <style>
        body { font-family: Arial, sans-serif; }

        /* Ortalayıcı */
        .satisWrap {
            min-height: 70vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 25px 10px;
        }

        /* Kart */
        .satisCard {
            width: 520px;
            border-radius: 18px;
            padding: 22px;
            background: #fff;
            box-shadow: 0 12px 34px rgba(0,0,0,0.10);
            border: 1px solid rgba(0,0,0,0.06);
            position: relative;
            overflow: hidden;
        }

        /* Üst şerit */
        .satisCard:before {
            content: "";
            position: absolute;
            top: 0; left: 0; right: 0;
            height: 6px;
            background: linear-gradient(90deg, #4caf50, #00bcd4);
        }

        .satisTitle {
            font-size: 20px;
            font-weight: 900;
            margin: 6px 0 6px 0;
            text-align: center;
        }

        .satisSub {
            text-align: center;
            color: #777;
            font-size: 12px;
            margin-bottom: 16px;
        }

        /* Label */
        .fieldLabel {
            font-weight: 800;
            margin: 10px 0 6px 0;
            display: block;
            color: #333;
        }

        /* Input */
        .form-control {
            width: 100%;
            height: 42px;
            border-radius: 12px;
            border: 1px solid rgba(0,0,0,0.12);
            box-shadow: none;
        }

        .form-control:focus {
            border-color: rgba(0,188,212,0.55);
            box-shadow: 0 0 0 3px rgba(0,188,212,0.12);
        }

        /* Açıklama biraz yüksek dursun */
        #txt_Aciklama {
            height: 90px;
            resize: none;
        }

        /* Buton */
        #Button1 {
            width: 100%;
            height: 46px;
            border-radius: 12px;
            font-weight: 900;
            margin-top: 14px;
        }

        /* Küçük ipucu yazısı */
        .hint {
            margin-top: 10px;
            text-align: center;
            color: #777;
            font-size: 12px;
        }

        @media (max-width: 560px) {
            .satisCard { width: 100%; }
        }
        .red {
            color:red;
        }
    </style>

    <form id="form1" runat="server">

        <div class="satisWrap">
            <div class="satisCard">

                <div class="satisTitle">Satış Yap</div>
                <div class="satisSub">Yeni çiçek eklemek için bilgileri doldur</div>

                <span class="fieldLabel">Çiçek Adı</span>
                <asp:TextBox CssClass="form-control" ID="txt_CicekAdi" runat="server" placeholder="Örn: Kırmızı Gül Buketi"></asp:TextBox>

                <span class="fieldLabel">Fiyat</span>
                <asp:TextBox CssClass="form-control" ID="txt_Fiyat" runat="server" placeholder="Örn: 150, Lütfen tam sayı giriniz."></asp:TextBox>

                <span class="fieldLabel">Stok</span>
                <asp:TextBox CssClass="form-control" ID="txt_Stok" runat="server" placeholder="Örn: 25"></asp:TextBox>

                <span class="fieldLabel">Açıklama</span>
                <asp:TextBox CssClass="form-control" ID="txt_Aciklama" runat="server" placeholder="Ürün açıklaması..."></asp:TextBox>

                <span class="fieldLabel">Resim Yolu</span>
                <asp:TextBox CssClass="form-control" ID="txt_Resim" runat="server" placeholder="Örn: /img/gul.jpg"></asp:TextBox>

                <asp:Button CssClass="btn btn-success" ID="Button1" runat="server" Text="Satış Yap" OnClick="Button1_Click" /><br>
                <asp:Label CssClass="red" ID="lbl_Uyari" runat="server" Text=""></asp:Label>
                <div class="hint">İpucu: Resim yolunu doğru vermezsen görsel boş çıkabilir.</div>
                
            </div>
        </div>

    </form>

</asp:Content>
