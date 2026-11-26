<%@ Page Title="" Language="C#" MasterPageFile="~/Layout1.Master" AutoEventWireup="true" CodeBehind="Yorumlar.aspx.cs" Inherits="Çiçek_Sepeti.Yorumlar" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainConcent" runat="server">

    <form id="form1" runat="server">

        <style>
            body {
                font-family: Arial, sans-serif;
            }

            .pageWrap {
                width: 100%;
                max-width: 1400px; /* çok büyük ekranda bile güzel */
                margin: 20px auto 40px auto;
                padding: 0 24px; /* kenarlardan nefes alsın */
            }


            /* Ürün kartı */
            table.w-100 {
                width: 100%;
                border-radius: 18px;
                background: #fff;
                border: 1px solid rgba(0,0,0,0.06);
                box-shadow: 0 12px 34px rgba(0,0,0,0.10);
                overflow: hidden;
                margin-bottom: 14px;
            }

                table.w-100 td {
                    padding: 0;
                }

            .productTop {
                padding: 16px 16px 12px 16px;
                position: relative;
            }

                .productTop:before {
                    content: "";
                    position: absolute;
                    top: 0;
                    left: 0;
                    right: 0;
                    height: 6px;
                    background: linear-gradient(90deg, #00bcd4, #4caf50, #e91e63);
                }

            .productName {
                margin: 10px 0 6px 0;
                font-size: 22px;
                font-weight: 900;
                color: #222;
                line-height: 1.1;
            }

            .imgWrap {
                padding: 0 16px 12px 16px;
            }

            table.w-100 img {
                width: 100% !important;
                height: 260px !important;
                object-fit: cover;
                border-radius: 16px;
                box-shadow: 0 10px 22px rgba(0,0,0,0.12);
                display: block;
            }

            .descWrap {
                padding: 0 16px 12px 16px;
                color: #555;
                font-size: 13px;
                line-height: 1.45;
                display: -webkit-box;
                -webkit-line-clamp: 3;
                -webkit-box-orient: vertical;
                overflow: hidden;
            }

            .metaRow {
                padding: 0 16px 16px 16px;
                display: flex;
                align-items: center;
                justify-content: space-between;
                gap: 10px;
                flex-wrap: wrap;
            }

            .pill {
                padding: 8px 12px;
                border-radius: 999px;
                font-weight: 900;
                font-size: 12px;
                white-space: nowrap;
            }

            .stockPill {
                background: rgba(46,125,50,0.10);
                border: 1px solid rgba(46,125,50,0.16);
                color: #2e7d32;
            }

            .pricePill {
                background: rgba(233,30,99,0.14);
                border: 1px solid rgba(233,30,99,0.20);
                color: #c2185b;
            }

            /* Yorum form kartı */
            .formCard {
                margin-top: 14px;
                padding: 16px;
                border-radius: 18px;
                background: #fff;
                border: 1px solid rgba(0,0,0,0.06);
                box-shadow: 0 12px 34px rgba(0,0,0,0.10);
            }

            .formTitle {
                font-size: 16px;
                font-weight: 900;
                color: #222;
                margin: 0 0 10px 0;
            }

            .formSub {
                color: #777;
                font-size: 12px;
                margin-bottom: 14px;
            }

            .fieldRow {
                display: flex;
                gap: 10px;
                flex-wrap: wrap;
            }

            .input {
                width: 100%;
                height: 42px;
                border-radius: 14px;
                border: 1px solid rgba(0,0,0,0.10);
                padding: 10px 12px;
                outline: none;
                font-weight: 700;
                transition: .15s;
            }

                .input:focus {
                    border-color: rgba(0,188,212,0.55);
                    box-shadow: 0 0 0 4px rgba(0,188,212,0.12);
                }

            /* Puan kutusu küçük olsun */
            .puanBox {
                flex: 0 0 180px;
                max-width: 180px;
            }

            .commentBox {
                width: 100%;
                min-height: 110px;
                resize: vertical;
                border-radius: 16px;
            }

            .hint {
                margin-top: 8px;
                font-size: 11px;
                color: #888;
                font-weight: 700;
            }

            .btnSend {
                margin-top: 12px;
                width: 100%;
                height: 44px;
                border-radius: 14px;
                font-weight: 900;
            }

            @media (max-width: 520px) {
                table.w-100 img {
                    height: 200px !important;
                }

                .puanBox {
                    flex: 1 1 100%;
                    max-width: 100%;
                }
            }
            .red{
                color:red;
            }
        </style>

        <div class="pageWrap">

            <!-- ÜRÜN -->
            
            <asp:DataList ID="DataList1" runat="server">
                <ItemTemplate>
                    <table class="w-100">
                        <tr>
                            <td>
                                <div class="productTop">
                                    <div class="productName">
                                        <asp:Label ID="Label1" runat="server" Text='<%# Eval("CicekAdi") %>'></asp:Label>
                                    </div>
                                </div>

                                <div class="imgWrap">
                                    <asp:Image ID="Image1" runat="server" Height="77px" ImageUrl='<%# Eval("ResimYolu") %>' Width="138px" />
                                </div>

                                <div class="descWrap">
                                    <asp:Label ID="Label2" runat="server" Text='<%# Eval("Aciklama") %>'></asp:Label>
                                </div>

                                <div class="metaRow">
                                    <span class="pill stockPill">Stok:
                                        <asp:Label ID="Label3" runat="server" Text='<%# Eval("StokAdedi") %>'></asp:Label>
                                    </span>

                                    <span class="pill pricePill">₺
                                        <asp:Label ID="Label4" runat="server" Text='<%# Eval("Fiyat") %>'></asp:Label>
                                    </span>
                                </div>
                            </td>
                        </tr>
                    </table>
                </ItemTemplate>
            </asp:DataList>

            <!-- YORUM FORMU -->

            <div class="formCard">
                <asp:Label CssClass="red" ID="lbl_Uyari" runat="server" Text=""></asp:Label>
                <div class="formTitle">Yorum Yap</div>
                <div class="formSub">Puan ver ve kısa yorumunu yaz. (Puan: 1-5)</div>

                <div class="fieldRow">
                    <div class="puanBox">
                        <asp:TextBox ID="txt_puan" runat="server" CssClass="input" placeholder="Puan (1-5)"></asp:TextBox>
                        <div class="hint">⭐ Örn: 5</div>
                    </div>

                    <div style="flex: 1 1 320px;">
                        <asp:TextBox ID="txt_yorum" runat="server" CssClass="input commentBox" TextMode="MultiLine" placeholder="Yorumunuz..."></asp:TextBox>
                        <div class="hint">💬 Kısa ve net yazarsan daha iyi görünür.</div>
                    </div>
                </div>

                <asp:Button ID="Button1" runat="server" CssClass="btn btn-success btnSend" OnClick="Button1_Click" Text="Gönder" />

            </div>

        </div>

    </form>

</asp:Content>
