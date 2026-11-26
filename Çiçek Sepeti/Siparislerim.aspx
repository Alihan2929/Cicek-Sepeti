<%@ Page Title="" Language="C#" MasterPageFile="~/Layout1.Master" AutoEventWireup="true" CodeBehind="Siparislerim.aspx.cs" Inherits="Çiçek_Sepeti.Siparislerim" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainConcent" runat="server">

    <form id="form1" runat="server">

        <style>
            body {
                font-family: Arial, sans-serif;
            }

            /* Header */
            .ordersHeader {
                width: 100%;
                margin: 16px auto 14px auto;
                padding: 16px 18px;
                border-radius: 18px;
                background: #fff;
                border: 1px solid rgba(0,0,0,0.06);
                box-shadow: 0 12px 34px rgba(0,0,0,0.10);
                position: relative;
                overflow: hidden;
                display: flex;
                align-items: center;
                justify-content: space-between;
                gap: 12px;
            }

                .ordersHeader:before {
                    content: "";
                    position: absolute;
                    top: 0;
                    left: 0;
                    right: 0;
                    height: 6px;
                    background: linear-gradient(90deg, #00bcd4, #4caf50);
                }

            .ordersTitle {
                margin: 6px 0 0 0;
                font-size: 20px;
                font-weight: 900;
                color: #222;
            }

            .ordersSub {
                margin-top: 4px;
                font-size: 12px;
                color: #777;
            }

            .ordersBadge {
                display: inline-flex;
                align-items: center;
                gap: 8px;
                padding: 10px 14px;
                border-radius: 999px;
                background: rgba(0,188,212,0.10);
                border: 1px solid rgba(0,188,212,0.18);
                color: #007c91;
                font-weight: 900;
                font-size: 12px;
                white-space: nowrap;
            }

            /* Kart (RepeatColumns=4 ile uyumlu) */
            table.w-100 {
                width: 100%;
                margin: 12px;
                padding: 0;
                border-radius: 18px;
                background: #fff;
                border: 1px solid rgba(0,0,0,0.06);
                box-shadow: 0 12px 34px rgba(0,0,0,0.10);
                overflow: hidden;
                transition: .18s;
            }

                table.w-100:hover {
                    transform: translateY(-4px);
                    box-shadow: 0 18px 40px rgba(0,0,0,0.14);
                }

                table.w-100 td {
                    padding: 0;
                }

            /* Kart iç layout */
            .cardTop {
                padding: 14px 14px 10px 14px;
            }

            .nameRow {
                display: flex;
                align-items: center;
                justify-content: space-between;
                gap: 8px;
                margin-bottom: 10px;
            }

            .name {
                font-weight: 900;
                font-size: 16px;
                color: #222;
                line-height: 1.15;
            }

            .statusPill {
                padding: 6px 10px;
                border-radius: 999px;
                background: rgba(255,193,7,0.14);
                border: 1px solid rgba(255,193,7,0.22);
                color: #7a5b00;
                font-weight: 900;
                font-size: 11px;
                white-space: nowrap;
            }

            /* Resim */
            .imgWrap {
                padding: 0 14px 10px 14px;
            }

                .imgWrap img {
                    width: 100% !important;
                    height: 160px !important;
                    object-fit: cover;
                    border-radius: 16px;
                    box-shadow: 0 10px 22px rgba(0,0,0,0.12);
                    display: block;
                }

            /* Detaylar */
            .details {
                padding: 8px 14px 12px 14px;
                border-top: 1px solid rgba(0,0,0,0.06);
            }

            .line {
                display: flex;
                align-items: flex-start;
                gap: 8px;
                margin: 7px 0;
                color: #555;
                font-size: 12px;
                line-height: 1.35;
            }

            .ic {
                width: 22px;
                height: 22px;
                border-radius: 10px;
                display: flex;
                align-items: center;
                justify-content: center;
                background: rgba(0,0,0,0.05);
                font-size: 12px;
                flex: 0 0 22px;
                margin-top: 1px;
            }

            .addr {
                display: -webkit-box;
                -webkit-line-clamp: 2;
                -webkit-box-orient: vertical;
                overflow: hidden;
            }

            /* Alt bar */
            .bottomBar {
                display: flex;
                align-items: center;
                justify-content: space-between;
                gap: 10px;
                padding: 12px 14px;
                background: rgba(0,0,0,0.02);
                border-top: 1px solid rgba(0,0,0,0.06);
                flex-wrap: wrap;
            }

            .dateMini {
                color: #666;
                font-size: 11px;
                font-weight: 800;
                white-space: nowrap;
            }

            .pricePill {
                padding: 8px 12px;
                border-radius: 999px;
                background: linear-gradient(135deg, rgba(233,30,99,0.15), rgba(0,188,212,0.12));
                border: 1px solid rgba(233,30,99,0.20);
                color: #c2185b;
                font-weight: 900;
                font-size: 13px;
                white-space: nowrap;
            }

            /* Adet pill */
            .adetPill {
                padding: 7px 10px;
                border-radius: 999px;
                background: rgba(76,175,80,0.12);
                border: 1px solid rgba(76,175,80,0.18);
                color: #2e7d32;
                font-weight: 900;
                font-size: 12px;
                white-space: nowrap;
            }

            /* Yorum butonu */
            #Button1 {
                border-radius: 14px;
                font-weight: 900;
                height: 36px;
                padding: 6px 12px;
            }

            @media (max-width: 520px) {
                table.w-100 {
                    margin: 10px 0;
                }

                .imgWrap img {
                    height: 200px !important;
                }

                #Button1 {
                    width: 100%;
                }
            }
        </style>

        <div class="ordersHeader">
            <div>
                <div class="ordersTitle">Siparişlerim</div>
                <div class="ordersSub">Geçmiş siparişlerini burada görebilirsin</div>
            </div>
            <div class="ordersBadge">✅ Sipariş Takibi</div>
        </div>

        <asp:DataList ID="DataList1" runat="server" RepeatColumns="4" >
            <ItemTemplate>

                <table class="w-100">
                    <tr>
                        <td>

                            <!-- ÜST: AD + DURUM -->
                            <div class="cardTop">
                                <div class="nameRow">
                                    <div class="name">
                                        <asp:Label ID="Label1" runat="server" Text='<%# Eval("AdSoyad") %>'></asp:Label>
                                    </div>
                                    <div class="statusPill">
                                        <asp:Label ID="Label5" runat="server" Text='<%# Eval("Durum") %>'></asp:Label>
                                    </div>
                                </div>
                            </div>

                            <!-- RESİM -->
                            <div class="imgWrap">
                                <asp:Image ID="Image1" runat="server" Height="60px" Width="86px"
                                    ImageUrl='<%# Eval("ResimYolu") %>' />
                            </div>

                            <!-- DETAYLAR -->
                            <div class="details">

                                <div class="line">
                                    <div class="ic">📞</div>
                                    <div>
                                        <asp:Label ID="Label2" runat="server" Text='<%# Eval("Telefon") %>'></asp:Label>
                                    </div>
                                </div>

                                <div class="line">
                                    <div class="ic">🏙</div>
                                    <div>
                                        <asp:Label ID="Label3" runat="server" Text='<%# Eval("Sehir") %>'></asp:Label>
                                    </div>
                                </div>

                                <div class="line">
                                    <div class="ic">📍</div>
                                    <div class="addr">
                                        <asp:Label ID="Label4" runat="server" Text='<%# Eval("Adres") %>'></asp:Label>
                                    </div>
                                </div>

                            </div>

                            <!-- ALT: TARİH + ADET + TUTAR + YORUM -->
                            <div class="bottomBar">
                                <div class="dateMini">
                                    <asp:Label ID="Label6" runat="server" Text='<%# Eval("SiparisTarihi") %>'></asp:Label>
                                </div>

                                <div class="adetPill">
                                    Adet:
                                    <asp:Label ID="Label8" runat="server" Text='<%# Eval("Adet") %>'></asp:Label>
                                </div>

                                <div class="pricePill">
                                    ₺
                                    <asp:Label ID="Label7" runat="server" Text='<%# Eval("Tutar") %>'></asp:Label>
                                </div>

                                <asp:Button ID="Button1" runat="server" Text="Yorum Yap" CssClass="btn btn-info" OnClick="Button1_Click2" CommandArgument='<%# Eval("CicekID") %>' />
                            </div>

                        </td>
                    </tr>
                </table>

            </ItemTemplate>
        </asp:DataList>


    </form>

</asp:Content>
