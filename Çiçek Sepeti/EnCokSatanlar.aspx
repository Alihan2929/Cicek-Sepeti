    <%@ Page Title="En Çok Satanlar" Language="C#" MasterPageFile="~/Layout2.Master" AutoEventWireup="true" CodeBehind="EnCokSatanlar.aspx.cs" Inherits="Çiçek_Sepeti.EnCokSatanlar" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="MainConcent" runat="server">
    <form id="form1" runat="server">
        <style>
            body { font-family: 'Segoe UI', sans-serif; background-color: #f0f2f5; }

            .adminContainer {
                max-width: 1100px;
                margin: 0 auto;
                padding: 20px;
            }

            /* HEADER */
            .adminHeader {
                padding: 25px; border-radius: 20px; background: #fff;
                margin-bottom: 25px; border-top: 6px solid #ffb300; /* Çok satanlar için altın rengi */
                box-shadow: 0 4px 15px rgba(0,0,0,0.05);
            }
            .adminHeader h2 { margin: 0; font-size: 24px; font-weight: 900; color: #1a202c; }
            .adminHeader p { margin: 5px 0 0; color: #718096; font-size: 14px; }

            /* LISTE YAPISI */
            .satisGrid { width: 100%; border-spacing: 0 10px; border-collapse: separate; }
        
            .satisSatir {
                background: #fff;
                border-radius: 15px;
                box-shadow: 0 4px 12px rgba(0,0,0,0.04);
                transition: 0.2s;
            }
            .satisSatir:hover { transform: scale(1.01); box-shadow: 0 6px 20px rgba(0,0,0,0.08); }

            .hucre { padding: 20px; vertical-align: middle; }

            /* SIRA NO */
            .rankNum {
                width: 50px; height: 50px; background: #fff8e1; color: #ffb300;
                border-radius: 50%; display: flex; align-items: center; justify-content: center;
                font-size: 20px; font-weight: 900; border: 2px solid #ffecb3;
            }

            /* ÇİÇEK ADI */
            .cicekAdi { font-size: 18px; font-weight: 800; color: #2d3748; }

            /* SATIŞ SAYISI */
            .satisLabel { font-size: 12px; color: #a0aec0; font-weight: 700; text-transform: uppercase; }
            .satisDeger { 
                font-size: 18px; font-weight: 900; color: #38a169; 
                background: #f0fff4; padding: 6px 15px; border-radius: 10px;
            }

            @media(max-width:768px) {
                .hucre { padding: 10px; }
                .cicekAdi { font-size: 15px; }
            }
        </style>

        <div class="adminContainer">
            <div class="adminHeader">
                <div>
                    <h2>🏆 En Çok Satan Çiçekler</h2>
                    <p>En yüksek satış performansına sahip ürünlerin listesi.</p>
                </div>
            </div>

            <asp:DataList ID="DataList1" runat="server" CssClass="satisGrid" Width="100%">
                <ItemTemplate>
                    <div class="satisSatir">
                        <table style="width:100%;">
                            <tr>
                                <td class="hucre" style="width:80px;">
                                    <div class="rankNum">#<%# Container.ItemIndex + 1 %></div>
                                </td>
                                <td class="hucre">
                                    <div class="cicekAdi">
                                        <asp:Label ID="Label1" runat="server" Text='<%# Eval("CicekAdi") %>'></asp:Label>
                                    </div>
                                </td>
                                <td class="hucre" style="text-align:right;">
                                    <span class="satisLabel">Toplam Satış:</span><br />
                                    <span class="satisDeger">
                                        <asp:Label ID="Label2" runat="server" Text='<%# Eval("ToplamSatis") %>'></asp:Label> Adet
                                    </span>
                                </td>
                            </tr>
                        </table>
                    </div>
                </ItemTemplate>
            </asp:DataList>
        </div>
    </form>
    </asp:Content>