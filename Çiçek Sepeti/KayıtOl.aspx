<%@ Page Title="" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="KayıtOl.aspx.cs" Inherits="Çiçek_Sepeti.KayıtOl" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainConcent" runat="server">

    <style>
        body {
            font-family: Arial, sans-serif;
        }

        /* Ortalayıcı */
        .authWrap {
            min-height: 70vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 25px 10px;
        }

        /* Kart */
        .kayitOl {
            width: 420px;
            border-radius: 18px;
            padding: 22px;
            background: #fff;
            box-shadow: 0 10px 28px rgba(0,0,0,0.10);
            border: 1px solid rgba(0,0,0,0.06);
            position: relative;
            overflow: hidden;
        }

        /* Üst renk şeridi */
        .kayitOl:before {
            content: "";
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 6px;
            background: linear-gradient(90deg, #4caf50, #8bc34a);
        }

        .kayitOl:hover {
            box-shadow: 0 14px 34px rgba(0,0,0,0.13);
            transform: translateY(-2px);
            transition: 0.2s;
        }

        /* Başlık */
        .authTitle {
            font-size: 20px;
            font-weight: 800;
            margin: 6px 0 14px 0;
            text-align: center;
        }

        .authSub {
            text-align: center;
            color: #777;
            font-size: 12px;
            margin-bottom: 18px;
        }

        /* Label */
        .fieldLabel {
            font-weight: 700;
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
            border-color: rgba(76,175,80,0.55);
            box-shadow: 0 0 0 3px rgba(76,175,80,0.12);
        }

        /* Buton */
        #Button1 {
            width: 100%;
            height: 44px;
            border-radius: 12px;
            font-weight: 800;
            margin-top: 14px;
        }

        /* Mesaj */
        #txt_Kontrol {
            display: block;
            margin-top: 10px;
            font-weight: 700;
            color: #d32f2f;
            text-align: center;
        }

        /* Alt link */
        .authFooter {
            margin-top: 14px;
            text-align: center;
            font-size: 12px;
            color: #666;
        }

        .authFooter a {
            color: #4caf50;
            font-weight: 700;
            text-decoration: none;
        }

        .authFooter a:hover {
            text-decoration: underline;
        }

        /* Mobil */
        @media (max-width: 480px) {
            .kayitOl { width: 100%; }
        }
    </style>

    <form id="form1" runat="server">

        <div class="authWrap">
            <div class="kayitOl">

                <div class="authTitle">Kayıt Ol</div>
                <div class="authSub">Hesabını oluştur, alışverişe hemen başla</div>

                <span class="fieldLabel">Ad Soyad</span>
                <asp:TextBox CssClass="form-control" ID="txt_AdSoyad" runat="server"
                    placeholder="Adınız Soyadınız"></asp:TextBox>

                <span class="fieldLabel">E-Mail</span>
                <asp:TextBox CssClass="form-control" ID="txt_Email" runat="server"
                    placeholder="ornek@mail.com"></asp:TextBox>

                <span class="fieldLabel">Şifre</span>
                <asp:TextBox CssClass="form-control" ID="txt_Sifre" runat="server"
                    TextMode="Password" placeholder="••••••••"></asp:TextBox>

                <asp:Button CssClass="btn btn-success"
                    ID="Button1"
                    runat="server"
                    Text="Kayıt Ol"
                    OnClick="Button1_Click"
                    CausesValidation="false" />

                <asp:Label ID="txt_Kontrol" runat="server" Text=""></asp:Label>

                <div class="authFooter">
                    Zaten hesabın var mı? <a href="GirisYap.aspx">Giriş Yap</a>
                </div>

            </div>
        </div>

    </form>

</asp:Content>
