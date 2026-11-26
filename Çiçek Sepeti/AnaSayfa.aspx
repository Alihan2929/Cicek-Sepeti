<%@ Page Title="Çiçek Sepeti | Akış" Language="C#" MasterPageFile="~/Layout.Master"
    EnableEventValidation="false" AutoEventWireup="true"
    CodeBehind="AnaSayfa.aspx.cs" Inherits="Çiçek_Sepeti.WebForm1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainConcent" runat="server">
<form id="form1" runat="server">
    
<style>
    body { font-family: 'Segoe UI', system-ui, -apple-system, sans-serif; background-color: #f5f8fa; }

    /* Ana Konteyner - Twitter tarzı dar orta akış */
    .feed-container {
        max-width: 650px;
        margin: 20px auto;
        display: flex;
        flex-direction: column;
        gap: 20px;
    }

    /* 1. YENİ GÖNDERİ OLUŞTURMA ALANI */
    .create-post-box {
        background-color: #ffffff;
        border-radius: 16px;
        padding: 20px;
        box-shadow: 0 1px 3px rgba(0, 0, 0, 0.08);
        border: 1px solid #eff3f4;
        display: flex;
        gap: 15px;
    }

    .user-avatar-small {
        width: 48px;
        height: 48px;
        border-radius: 50%;
        background-color: #cfd9de;
        object-fit: cover;
    }

    .post-input-area {
        flex: 1;
        display: flex;
        flex-direction: column;
        gap: 10px;
    }

    .txt-tweet {
        width: 100%;
        border: none;
        resize: none;
        font-size: 18px;
        font-family: inherit;
        outline: none;
        background: transparent;
        min-height: 50px;
    }

    .post-actions {
        display: flex;
        justify-content: flex-end;
        border-top: 1px solid #eff3f4;
        padding-top: 10px;
    }

    .btn-tweet {
        background-color: #1d9bf0;
        color: white;
        border: none;
        border-radius: 20px;
        padding: 8px 20px;
        font-weight: bold;
        font-size: 15px;
        cursor: pointer;
        transition: 0.2s;
    }

    .btn-tweet:hover { background-color: #1a8cd8; }

    /* 2. TANIYOR OLABİLECEKLERİN ALANI */
    .suggestions-box {
        background-color: #ffffff;
        border-radius: 16px;
        padding: 15px 20px;
        box-shadow: 0 1px 3px rgba(0, 0, 0, 0.08);
        border: 1px solid #eff3f4;
    }

    .suggestions-header {
        font-size: 18px;
        font-weight: 800;
        margin-bottom: 15px;
        color: #0f1419;
    }

    .suggestions-list {
        display: flex;
        gap: 15px;
        overflow-x: auto;
        padding-bottom: 10px;
        scrollbar-width: thin;
    }

    .suggestion-card {
        min-width: 130px;
        border: 1px solid #eff3f4;
        border-radius: 12px;
        padding: 15px;
        display: flex;
        flex-direction: column;
        align-items: center;
        text-align: center;
        gap: 8px;
    }

    .suggestion-card img {
        width: 60px;
        height: 60px;
        border-radius: 50%;
    }

    .suggestion-name { font-weight: bold; font-size: 14px; color: #0f1419; }
    .suggestion-username { font-size: 13px; color: #536471; margin-bottom: 5px; }

    .btn-follow {
        background-color: #0f1419;
        color: white;
        border: none;
        border-radius: 20px;
        padding: 6px 15px;
        font-size: 13px;
        font-weight: bold;
        cursor: pointer;
        width: 100%;
    }

    .btn-follow:hover { background-color: #272c30; }

    /* 3. ÇİÇEK VERİLERİNİN AKIŞ (FEED) OLARAK GÖRÜNÜMÜ */
    .feed-list {
        width: 100%;
        display: flex;
        flex-direction: column;
        gap: 15px;
    }

    .feed-post {
        background-color: #ffffff;
        border-radius: 16px;
        padding: 20px;
        box-shadow: 0 1px 3px rgba(0, 0, 0, 0.08);
        border: 1px solid #eff3f4;
        display: flex;
        flex-direction: column;
        gap: 12px;
    }

    .post-header-info {
        display: flex;
        align-items: center;
        gap: 10px;
    }

    .post-author-name {
        font-size: 16px;
        font-weight: 800;
        color: #0f1419;
        text-transform: capitalize;
    }

    .post-author-handle {
        font-size: 14px;
        color: #536471;
    }

    .post-text-content {
        font-size: 15px;
        color: #0f1419;
        line-height: 1.5;
    }

    /* Çiçek resmini post içindeki medya dosyası gibi gösteriyoruz */
    .post-media {
        width: 100%;
        max-height: 400px;
        object-fit: cover;
        border-radius: 16px;
        border: 1px solid #eff3f4;
        margin-top: 5px;
    }

    /* Çiçek detaylarını sosyal medya etkileşim barlarına dönüştürdük */
    .post-interaction-bar {
        display: flex;
        align-items: center;
        justify-content: space-between;
        margin-top: 10px;
        padding-top: 10px;
        border-top: 1px solid #eff3f4;
    }

    .stat-badge {
        font-size: 14px;
        font-weight: 600;
        color: #536471;
        display: flex;
        align-items: center;
        gap: 5px;
    }

    .price-badge { color: #1d9bf0; font-size: 16px; font-weight: 800; }
    .rating-badge { color: #ffb300; }
    .stock-badge { color: #00ba7c; }

    /* Orijinal Sepete Ekle Butonu */
    .btn-action-main {
        background-color: #2e7d32;
        color: white;
        border: none;
        border-radius: 20px;
        padding: 8px 20px;
        font-weight: bold;
        font-size: 14px;
        cursor: pointer;
        transition: 0.2s;
    }

    .btn-action-main:hover { background-color: #1b5e20; }
</style>

<div class="feed-container">

    <!-- 1. YAZI YAZMA (TWEET) ALANI -->
    <div class="create-post-box">
        <img src="https://ui-avatars.com/api/?name=Alihan&background=1d9bf0&color=fff" class="user-avatar-small" alt="Profil" />
        <div class="post-input-area">
            <asp:TextBox ID="txtYeniGonderi" runat="server" CssClass="txt-tweet" TextMode="MultiLine" Rows="2" placeholder="Neler oluyor?"></asp:TextBox>
            <div class="post-actions">
                <asp:Button ID="btnPaylas" runat="server" Text="Yankıla" CssClass="btn-tweet" />
            </div>
        </div>
    </div>

    <!-- 2. TANIYOR OLABİLECEKLERİN ALANI -->
    <div class="suggestions-box">
        <div class="suggestions-header">Tanıyor Olabileceklerin</div>
        <div class="suggestions-list">
            
            <div class="suggestion-card">
                <img src="https://ui-avatars.com/api/?name=A+B" alt="Avatar" />
                <span class="suggestion-name">Ahmet Yılmaz</span>
                <span class="suggestion-username">@ahmety</span>
                <button type="button" class="btn-follow">Takip Et</button>
            </div>

            <div class="suggestion-card">
                <img src="https://ui-avatars.com/api/?name=M+K" alt="Avatar" />
                <span class="suggestion-name">Mehmet Kaya</span>
                <span class="suggestion-username">@mkaya</span>
                <button type="button" class="btn-follow">Takip Et</button>
            </div>

            <div class="suggestion-card">
                <img src="https://ui-avatars.com/api/?name=E+C" alt="Avatar" />
                <span class="suggestion-name">Elif Can</span>
                <span class="suggestion-username">@elifc</span>
                <button type="button" class="btn-follow">Takip Et</button>
            </div>

        </div>
    </div>

    <!-- 3. AKIŞ ALANI (DataList RepeatLayout="Flow" ile HTML Tablosu olmaktan çıkarıldı) -->
    <asp:DataList ID="DataList1" runat="server" RepeatLayout="Flow" CssClass="feed-list">
    <ItemTemplate>

        <div class="feed-post">
            
            <!-- Post Başlığı: Çiçek adını yazar ismi gibi gösteriyoruz -->
            <div class="post-header-info">
                <img src="https://ui-avatars.com/api/?name=Sistem&background=0f1419&color=fff" class="user-avatar-small" style="width: 40px; height: 40px;" />
                <div>
                    <asp:Label CssClass="post-author-name" runat="server" Text='<%# Eval("CicekAdi") %>' />
                    <div class="post-author-handle">@cicek_sepeti • Otomatik Sistem Postu</div>
                </div>
            </div>

            <!-- Post Metni: Çiçek açıklaması -->
            <div class="post-text-content">
                <%# Eval("Aciklama") %>
            </div>

            <!-- Post Medyası: Çiçek resmi -->
            <asp:Image CssClass="post-media" runat="server" ImageUrl='<%# Eval("ResimYolu") %>' />

            <!-- Etkileşim ve Bilgi Barı (Fiyat, Stok, Puan) -->
            <div class="post-interaction-bar">
                
                <div style="display: flex; gap: 15px;">
                    <span class="stat-badge rating-badge">⭐ 5 / <%# Eval("OrtalamaPuan", "{0:N1}") %></span>
                    <span class="stat-badge stock-badge">📦 Stok: <%# Eval("StokAdedi") %></span>
                </div>
                
                <div style="display: flex; align-items: center; gap: 15px;">
                    <asp:Label CssClass="stat-badge price-badge" runat="server" Text='<%# Eval("Fiyat", "{0:N2} ₺") %>' />
                    
                    <!-- Orijinal Sepete Ekle Butonu - Backend bağlantıları korundu -->
                    <asp:Button CssClass="btn-action-main" 
                        runat="server" 
                        Text="🛒 Sepete Ekle" 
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