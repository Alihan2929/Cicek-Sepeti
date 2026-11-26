<%@ Page Title="" Language="C#" MasterPageFile="~/Layout2.Master" AutoEventWireup="true" EnableEventValidation="false" CodeBehind="EngelliKullanicilar.aspx.cs" Inherits="Çiçek_Sepeti.EngelliKullanicilar" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainConcent" runat="server">

    <form id="form1" runat="server">

        <style>
            body { font-family: Arial, sans-serif; }

            /* Sayfa üst başlık */
            .pageHeader{
                width: 1100px;
                max-width: 100%;
                margin: 16px auto 14px auto;
                padding: 16px 18px;
                border-radius: 18px;
                background: #fff;
                border: 1px solid rgba(0,0,0,0.06);
                box-shadow: 0 12px 34px rgba(0,0,0,0.10);
                position: relative;
                overflow: hidden;
                display:flex;
                align-items:center;
                justify-content:space-between;
                gap: 12px;
            }
            .pageHeader:before{
                content:"";
                position:absolute;
                top:0; left:0; right:0;
                height:6px;
                background: linear-gradient(90deg, #ff9800, #4caf50);
            }
            .pageTitle{
                margin: 6px 0 0 0;
                font-size: 20px;
                font-weight: 900;
                color:#222;
            }
            .pageSub{
                margin-top: 4px;
                font-size: 12px;
                color:#777;
            }
            .pageBadge{
                display:inline-flex;
                align-items:center;
                gap:8px;
                padding: 10px 14px;
                border-radius: 999px;
                background: rgba(255,152,0,0.12);
                border: 1px solid rgba(255,152,0,0.20);
                color:#8a5200;
                font-weight: 900;
                font-size: 12px;
                white-space: nowrap;
            }

            /* DataList kartları */
            .userCard{
                width: 260px;
                border-radius: 18px;
                background: #fff;
                border: 1px solid rgba(0,0,0,0.06);
                box-shadow: 0 12px 34px rgba(0,0,0,0.10);
                overflow: hidden;
                margin: 14px;
                transition: .18s;
            }
            .userCard:hover{
                transform: translateY(-4px);
                box-shadow: 0 18px 40px rgba(0,0,0,0.14);
            }

            .userTop{
                padding: 14px 14px 10px 14px;
                position: relative;
            }
            .userTop:before{
                content:"";
                position:absolute;
                top:0; left:0; right:0;
                height:6px;
                background: linear-gradient(90deg, #ff9800, #ff5722);
            }

            .nameRow{
                display:flex;
                align-items:flex-start;
                justify-content:space-between;
                gap: 10px;
            }
            .name{
                font-weight: 900;
                font-size: 16px;
                color:#222;
                line-height: 1.15;
            }
            .rolePill{
                padding: 6px 10px;
                border-radius: 999px;
                background: rgba(0,0,0,0.05);
                border: 1px solid rgba(0,0,0,0.08);
                color:#444;
                font-weight: 900;
                font-size: 11px;
                white-space: nowrap;
            }

            .userBody{
                padding: 10px 14px 12px 14px;
                border-top: 1px solid rgba(0,0,0,0.06);
            }

            .line{
                display:flex;
                align-items:flex-start;
                gap: 8px;
                margin: 8px 0;
                color:#555;
                font-size: 12px;
                line-height: 1.35;
            }
            .ic{
                width: 22px;
                height: 22px;
                border-radius: 10px;
                display:flex;
                align-items:center;
                justify-content:center;
                background: rgba(0,0,0,0.05);
                font-size: 12px;
                flex: 0 0 22px;
                margin-top: 1px;
            }

            .idRow{
                padding: 10px 14px 14px 14px;
                background: rgba(0,0,0,0.02);
                border-top: 1px solid rgba(0,0,0,0.06);
                display:flex;
                align-items:center;
                justify-content:space-between;
                gap: 10px;
            }
            .idPill{
                padding: 7px 10px;
                border-radius: 999px;
                background: rgba(33,150,243,0.10);
                border: 1px solid rgba(33,150,243,0.18);
                color:#0b5aa1;
                font-weight: 900;
                font-size: 11px;
                white-space: nowrap;
            }

            /* Buton */
            .btnFix{
                border-radius: 12px !important;
                font-weight: 900 !important;
                height: 40px;
                white-space: nowrap;
            }

            /* DataList tablo reset */
            table.nav-justified{
                width: 100%;
                margin: 0;
                border-collapse: collapse;
            }
            table.nav-justified td{ padding: 0; }

            @media (max-width: 520px){
                .userCard{ width: 100%; margin: 10px 0; }
            }
        </style>

        <!-- ÜST BAŞLIK -->
        <div class="pageHeader">
            <div>
                <div class="pageTitle">Engelli Kullanıcılar</div>
                <div class="pageSub">Engellediğin kullanıcıların engelini buradan kaldırabilirsin</div>
            </div>
            <div class="pageBadge">⛔ Engelli Liste</div>
        </div>

        <asp:DataList ID="DataList1" runat="server" RepeatColumns="4">
            <ItemTemplate>

                <div class="userCard">
                    <div class="userTop">
                        <div class="nameRow">
                            <div class="name">
                                <asp:Label ID="Label1" runat="server" Text='<%# Eval("AdSoyad") %>'></asp:Label>
                            </div>
                            <div class="rolePill">
                                <asp:Label ID="Label4" runat="server" Text='<%# Eval("Rol") %>'></asp:Label>
                            </div>
                        </div>
                    </div>

                    <div class="userBody">
                        <div class="line">
                            <div class="ic">📧</div>
                            <div><asp:Label ID="Label2" runat="server" Text='<%# Eval("Email") %>'></asp:Label></div>
                        </div>

                        <div class="line">
                            <div class="ic">🔒</div>
                            <div><asp:Label ID="Label3" runat="server" Text='<%# Eval("Sifre") %>'></asp:Label></div>
                        </div>
                    </div>

                    <div class="idRow">
                        <div class="idPill">
                            ID: <asp:Label ID="Label5" runat="server" Text='<%# Eval("KullaniciID") %>'></asp:Label>
                        </div>

                        <asp:Button CssClass="btn btn-success btnFix"
                            CommandArgument='<%# Eval("KullaniciID") %>'
                            ID="Button1" runat="server"
                            Text="Engeli Kaldır"
                            OnClick="Button1_Click" />
                    </div>
                </div>

            </ItemTemplate>
        </asp:DataList>

    </form>

</asp:Content>
