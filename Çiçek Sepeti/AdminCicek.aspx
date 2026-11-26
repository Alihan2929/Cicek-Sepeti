<%@ Page Title="Admin Çiçek Paneli" Language="C#" MasterPageFile="~/Layout2.Master" AutoEventWireup="true" EnableEventValidation="false" CodeBehind="AdminCicek.aspx.cs" Inherits="Çiçek_Sepeti.AdminCicek" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainConcent" runat="server">
<form id="form1" runat="server">
    <style>
        body { font-family: 'Segoe UI', sans-serif; background-color: #f0f2f5; }

        .adminContainer { max-width: 1200px; margin: 0 auto; padding: 20px; }

        /* HEADER */
        .adminHeader {
            padding: 25px; border-radius: 20px; background: #fff;
            margin-bottom: 25px; border-top: 6px solid #e91e63; 
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
        }
        .adminHeader h2 { margin: 0; font-size: 24px; font-weight: 900; }

        /* GRID AYARI - 4'lü Dizilim */
        .urunGrid { width: 100%; }
        .urunGrid td { padding: 10px; vertical-align: top; }

        /* KART TASARIMI */
        .urunKart {
            background: #fff; border-radius: 20px;
            overflow: hidden; transition: 0.3s;
            border: 1px solid #f0f0f0; box-shadow: 0 5px 15px rgba(0,0,0,0.05);
            display: flex; flex-direction: column;
            height: 420px; /* Sabit boy: Kartların hizasını korur */
            width: 100%;
        }
        .urunKart:hover { transform: translateY(-5px); box-shadow: 0 10px 25px rgba(0,0,0,0.1); }
        
        .urunResim { width: 100%; height: 180px; object-fit: cover; }
        .cardBody { padding: 15px; flex-grow: 1; display: flex; flex-direction: column; }
        
        .urunAdi { font-size: 17px; font-weight: 800; color: #2d3748; margin-bottom: 8px; height: 24px; overflow: hidden; }

        .metaRow { display: flex; justify-content: space-between; align-items: center; margin-bottom: 12px; }
        .fiyat { font-size: 17px; font-weight: 900; color: #e91e63; }
        .stok { font-size: 10px; font-weight: 800; color: #38a169; background: #f0fff4; padding: 4px 8px; border-radius: 6px; }
        
        .aciklama { 
            font-size: 12px; color: #718096; height: 36px; overflow: hidden; 
            display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; 
            margin-bottom: 15px; 
        }
        
        .btn-delete {
            width: 100%; padding: 10px; border-radius: 12px; border: none;
            background: #fff1f2; color: #e11d48; font-weight: 800; cursor: pointer;
            margin-top: auto; /* Butonu en alta yaslar */
        }
        .btn-delete:hover { background: #e11d48; color: #fff; }
    </style>

    <div class="adminContainer">
        <div class="adminHeader">
            <h2>🌸 Ürün Paneli</h2>
            <p>Çiçek listesini buradan yönetebilirsiniz.</p>
        </div>

        <asp:DataList ID="DataList1" runat="server" RepeatColumns="4" RepeatDirection="Horizontal" CssClass="urunGrid">
            <ItemTemplate>
                <div class="urunKart">
                    <asp:Image ID="Image1" runat="server" CssClass="urunResim" ImageUrl='<%# Eval("ResimYolu") %>' />
                    <div class="cardBody">
                        <div class="urunAdi"><%# Eval("CicekAdi") %></div>
                        <div class="metaRow">
                            <span class="fiyat"><%# Eval("Fiyat", "{0:C2}") %></span>
                            <span class="stok">STOK: <%# Eval("StokAdedi") %></span>
                        </div>
                        <div class="aciklama"><%# Eval("Aciklama") %></div>
                        <asp:Button ID="btnSil" runat="server" CssClass="btn-delete" Text="Sil" 
                            OnClick="Button1_Click" CommandArgument='<%#Eval("CicekID") %>'
                            OnClientClick="return confirm('Silinsin mi?');" />
                    </div>
                </div>
            </ItemTemplate>
        </asp:DataList>
    </div>
</form>
</asp:Content>