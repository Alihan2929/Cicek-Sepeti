<%@ Page Title="" Language="C#" MasterPageFile="~/Layout2.Master" AutoEventWireup="true" EnableEventValidation="false" CodeBehind="Kullanicilar.aspx.cs" Inherits="Çiçek_Sepeti.Kullanicilar" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainConcent" runat="server">
    <form id="form1" runat="server">

        <style>
            body { font-family: Arial, sans-serif; }

            /* Sayfa başlığı */
            .usersHeader{
                width: 1000px;
                max-width: 100%;
                margin: 18px auto 14px auto;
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
            .usersHeader:before{
                content:"";
                position:absolute;
                top:0; left:0; right:0;
                height:6px;
                background: linear-gradient(90deg, #00bcd4, #e91e63);
            }
            .usersTitle{
                margin: 6px 0 0 0;
                font-size: 20px;
                font-weight: 900;
                color:#222;
            }
            .usersSub{
                margin-top: 4px;
                font-size: 12px;
                color:#777;
            }
            .usersBadge{
                padding: 10px 14px;
                border-radius: 999px;
                background: rgba(0,188,212,0.10);
                border: 1px solid rgba(0,188,212,0.18);
                color:#007c91;
                font-weight: 900;
                font-size: 12px;
                white-space: nowrap;
            }

            /* Kullanıcı kartı */
            table.nav-justified{
                width: 320px;
                max-width: 100%;
                margin: 12px;
                padding: 14px;
                border-radius: 18px;
                background: #fff;
                border: 1px solid rgba(0,0,0,0.06);
                box-shadow: 0 12px 34px rgba(0,0,0,0.10);
                overflow: hidden;
                transition: .18s;
                position: relative;
                text-align: left;
            }
            table.nav-justified:hover{
                transform: translateY(-4px);
                box-shadow: 0 18px 40px rgba(0,0,0,0.14);
            }

            table.nav-justified td{
                padding: 6px 4px;
                vertical-align: top;
                word-break: break-word;
            }

            /* Üst bilgi satırları daha temiz */
            .infoLine{
                display:flex;
                align-items:flex-start;
                gap: 8px;
                font-size: 12px;
                color:#555;
                line-height: 1.35;
                margin: 6px 0;
            }
            .ic{
                width: 24px;
                height: 24px;
                border-radius: 10px;
                display:flex;
                align-items:center;
                justify-content:center;
                background: rgba(0,0,0,0.05);
                flex: 0 0 24px;
                margin-top: 1px;
            }

            /* Ad soyad satırı daha güçlü */
            .nameRow{
                font-size: 16px;
                font-weight: 900;
                color:#222;
                margin-bottom: 2px;
            }

            /* ID küçük rozet gibi */
            .idPill{
                display:inline-block;
                padding: 6px 10px;
                border-radius: 999px;
                background: rgba(156,39,176,0.12);
                border: 1px solid rgba(156,39,176,0.18);
                color:#6a1b9a;
                font-weight: 900;
                font-size: 12px;
                margin-top: 6px;
            }

            /* Buton */
            #Button1{
                width: 100%;
                border-radius: 14px;
                font-weight: 900;
                margin-top: 12px;
            }

            /* DataList içindeki elemanlar yan yana gelsin (RepeatColumns vermeden) */
            /* DataList genelde table render eder; margin ile zaten grid gibi durur */

            @media (max-width: 520px){
                table.nav-justified{
                    width: 100%;
                    margin: 10px 0;
                }
            }
        </style>

        <div class="usersHeader">
            <div>
                <div class="usersTitle">Kullanıcılar</div>
                <div class="usersSub">Kullanıcı listesini görüntüle ve engelleme işlemlerini yap</div>
            </div>
            <div class="usersBadge">👥 Yönetim Paneli</div>
        </div>

        <asp:DataList ID="DataList1" runat="server" RepeatColumns="3">
            <ItemTemplate>

                <table class="nav-justified">
                    <tr>
                        <td>
                            <div class="nameRow">
                                <asp:Label ID="Label1" runat="server" Text='<%#  "Adı Soyadı: " + Eval("AdSoyad") %>'></asp:Label>
                            </div>

                            <div class="infoLine">
                                <div class="ic">📧</div>
                                <div>
                                    <asp:Label ID="Label2" runat="server" Text='<%#  "E-mail: " + Eval("Email") %>'></asp:Label>
                                </div>
                            </div>

                            <div class="infoLine">
                                <div class="ic">🔒</div>
                                <div>
                                    <asp:Label ID="Label3" runat="server" Text='<%# "Şifre: " + Eval("Sifre") %>'></asp:Label>
                                </div>
                            </div>

                            <div class="infoLine">
                                <div class="ic">🧩</div>
                                <div>
                                    <asp:Label ID="Label4" runat="server" Text='<%# "Kişinin rolü: " + Eval("rol") %>'></asp:Label>
                                </div>
                            </div>

                            <div class="idPill">
                                ID: <asp:Label ID="Label5" runat="server" Text='<%#Eval("KullaniciID") %>'></asp:Label>
                            </div>

                            <asp:Button CssClass="btn btn-danger"
                                CommandArgument='<%# Eval("KullaniciID") %>'
                                ID="Button1" runat="server"
                                Text="Kullanıcıyı Engelle"
                                OnClick="Button1_Click" />

                        </td>
                    </tr>
                </table>

            </ItemTemplate>
        </asp:DataList>

    </form>
</asp:Content>
