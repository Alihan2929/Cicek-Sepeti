<%@ Page Title="" Language="C#" MasterPageFile="~/Layout2.Master" AutoEventWireup="true" CodeBehind="AdminSayfa.aspx.cs" Inherits="Çiçek_Sepeti.WebForm3" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainConcent" runat="server">

    <style>
        body { font-family: Arial, sans-serif; }

        .adminWrap{
            width: 1000px;
            max-width: 100%;
            margin: 18px auto 40px auto;
        }

        .adminHeader{
            padding: 18px 18px 16px 18px;
            border-radius: 18px;
            background: #fff;
            border: 1px solid rgba(0,0,0,0.06);
            box-shadow: 0 12px 34px rgba(0,0,0,0.10);
            position: relative;
            overflow: hidden;
            margin-bottom: 14px;
        }

        .adminHeader:before{
            content:"";
            position:absolute;
            top:0; left:0; right:0;
            height:6px;
            background: linear-gradient(90deg, #e91e63, #00bcd4, #4caf50);
        }

        .adminTitle{
            margin: 6px 0 0 0;
            font-size: 22px;
            font-weight: 900;
            color:#222;
        }

        .adminSub{
            margin-top: 6px;
            color:#777;
            font-size: 12px;
        }

        .cards{
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 14px;
        }

        .card{
            background:#fff;
            border-radius: 18px;
            border: 1px solid rgba(0,0,0,0.06);
            box-shadow: 0 12px 34px rgba(0,0,0,0.10);
            padding: 16px;
            transition: .18s;
            overflow:hidden;
            position: relative;
            min-height: 120px;
        }

        .card:hover{
            transform: translateY(-4px);
            box-shadow: 0 18px 40px rgba(0,0,0,0.14);
        }

        .cardIcon{
            width: 42px;
            height: 42px;
            border-radius: 14px;
            display:flex;
            align-items:center;
            justify-content:center;
            font-size: 18px;
            font-weight: 900;
            margin-bottom: 10px;
            background: rgba(0,0,0,0.06);
        }

        .cardLabel{
            color:#777;
            font-size: 12px;
            font-weight: 900;
            margin-bottom: 6px;
            letter-spacing: .2px;
        }

        .cardValue{
            font-size: 26px;
            font-weight: 900;
            color:#222;
            line-height: 1.1;
        }

        /* Kartlara renk dokunuşu */
        .c1:before, .c2:before, .c3:before{
            content:"";
            position:absolute;
            top:0; left:0; right:0;
            height:6px;
        }
        .c1:before{ background: linear-gradient(90deg, #00bcd4, #4caf50); }
        .c2:before{ background: linear-gradient(90deg, #ff9800, #ffc107); }
        .c3:before{ background: linear-gradient(90deg, #e91e63, #9c27b0); }

        .c1 .cardIcon{ background: rgba(0,188,212,0.12); color:#007c91; }
        .c2 .cardIcon{ background: rgba(255,152,0,0.14); color:#8a5a00; }
        .c3 .cardIcon{ background: rgba(233,30,99,0.14); color:#a30f46; }

        /* Mobil */
        @media (max-width: 900px){
            .cards{ grid-template-columns: 1fr; }
        }
    </style>

    <div class="adminWrap">

        <div class="adminHeader">
            <div class="adminTitle">Çiçek Sepeti Özeti</div>
            <div class="adminSub">Sistemin anlık durumunu hızlıca gör</div>
        </div>

        <div class="cards">

            <div class="card c1">
                <div class="cardIcon">👤</div>
                <div class="cardLabel">Aktif Kullanıcı Sayısı</div>
                <div class="cardValue">
                    <asp:Label ID="txt_ToplamKisi" runat="server" Text=""></asp:Label>
                </div>
            </div>

            <div class="card c2">
                <div class="cardIcon">🛒</div>
                <div class="cardLabel">Satılan Ürün Sayısı</div>
                <div class="cardValue">
                    <asp:Label ID="txt_ToplamSatis" runat="server" Text=""></asp:Label>
                </div>
            </div>

            <div class="card c3">
                <div class="cardIcon">₺</div>
                <div class="cardLabel">Toplam Ciro</div>
                <div class="cardValue">
                    <asp:Label ID="txt_ToplamKar" runat="server" Text=""></asp:Label>
                </div>
            </div>

        </div>

    </div>

</asp:Content>
