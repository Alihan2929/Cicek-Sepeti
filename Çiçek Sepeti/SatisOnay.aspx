<%@ Page Title="Satış Onayı" Language="C#" MasterPageFile="~/Layout2.Master" AutoEventWireup="true" EnableEventValidation="false" CodeBehind="SatisOnay.aspx.cs" Inherits="Çiçek_Sepeti.SatisOnay" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainConcent" runat="server">
<form id="form1" runat="server">
    <style>
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background-color: #f8f9fa; }
        .adminContainer { max-width: 1200px; margin: 0 auto; padding: 20px; }

        /* ÜST BAŞLIK ALANI */
        .approveHeader {
            padding: 25px; border-radius: 20px; background: #fff; margin-bottom: 25px;
            border-top: 6px solid #4caf50; box-shadow: 0 4px 15px rgba(0,0,0,0.05);
        }
        .approveHeader h2 { font-weight: 900; color: #333; margin: 0; }
        .approveHeader p { color: #777; margin-top: 5px; }

        .urunGrid { width: 100%; }
        
        /* MODERN ONAY KARTI */
        .approvalCard {
            background: #fff; border-radius: 20px; border: 1px solid #eee;
            display: flex; flex-direction: column; height: 500px; overflow: hidden;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
            margin: 10px;
            transition: 0.3s;
        }

        .approvalCard:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 25px rgba(0,0,0,0.1);
        }

        .imgBox img { width: 100%; height: 180px; object-fit: cover; }
        
        .cardContent { padding: 18px; flex-grow: 1; display: flex; flex-direction: column; }
        
        .title { font-weight: 800; font-size: 17px; margin-bottom: 12px; height: 42px; overflow: hidden; color: #222; }
        
        /* FİYAT VE STOK ETİKETLERİ */
        .pills { display: flex; justify-content: space-between; margin-bottom: 15px; }
        .pill { padding: 5px 12px; border-radius: 10px; font-size: 12px; font-weight: 700; }
        
        /* İstediğin fiyat formatı buradaki CSS ile destekleniyor */
        .price { background: #fff5f7; color: #e91e63; border: 1px solid #ffe4e6; }
        .stock { background: #e8f5e9; color: #2e7d32; border: 1px solid #c8e6c9; }

        .desc { font-size: 13px; color: #666; height: 55px; overflow: hidden; margin-bottom: 15px; line-height: 1.4; }
        .idTag { font-size: 11px; color: #aaa; margin-bottom: 15px; font-weight: 600; }

        /* BUTONLAR */
        .btnRow { display: flex; gap: 10px; margin-top: auto; }
        .btn-ok { 
            flex: 1; background: #38a169; color: #fff; border: none; 
            padding: 12px; border-radius: 12px; font-weight: 800; 
            cursor: pointer; transition: 0.2s;
        }
        .btn-ok:hover { background: #2f855a; box-shadow: 0 4px 12px rgba(56, 161, 105, 0.3); }
        
    </style>

    <div class="adminContainer">
        <div class="approveHeader">
            <h2>📦 Satış Onayı</h2>
            <p>Sisteme yeni eklenen ürünleri inceleyip mağazada yayınlanması için onay verin.</p>
        </div>

        <asp:DataList ID="DataList1" runat="server" RepeatColumns="4" RepeatDirection="Horizontal" CssClass="urunGrid">
            <ItemTemplate>
                <div class="approvalCard">
                    <div class="imgBox">
                        <asp:Image ID="Image1" runat="server" ImageUrl='<%# Eval("ResimYolu") %>' />
                    </div>

                    <div class="cardContent">
                        <div class="title"><%# Eval("CicekAdi") %></div>

                        <div class="pills">
                            <%-- Burada {0:N2} kullanarak fiyatı 75,00 formatına getirdik --%>
                            <span class="pill price">₺ <%# Eval("Fiyat", "{0:N2}") %></span>
                            <span class="pill stock">Stok: <%# Eval("StokAdedi") %></span>
                        </div>

                        <div class="desc"><%# Eval("Aciklama") %></div>

                        <div class="idTag">Sistem ID: #<%# Eval("CicekID") %></div>

                        <div class="btnRow">
                            <asp:Button ID="btnOnay" runat="server" 
                                CssClass="btn-ok" 
                                Text="✓ Satışı Onayla" 
                                OnClick="Button1_Click" 
                                CommandArgument='<%# Eval("CicekID") %>' />
                        </div>
                    </div>
                </div>
            </ItemTemplate>
        </asp:DataList>
    </div>
</form>
</asp:Content>