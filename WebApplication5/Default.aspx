<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="WebApplication5._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <style>

        main {
            display: grid;
            justify-items: center;
            grid-template-columns: 1fr 1fr;
            gap: 1rem 2rem;
        }

        .razred {
            justify-self: end;
        }

        .smena {
            justify-self: start;
        }


        .glass-card {
            width: 12rem;
            aspect-ratio: 1;
            position: relative;
            border-radius: 0.8rem;

        }

        input[type=submit]{
            grid-column: 1 / -1;
        }

        .glass-content {
            height: 100%;
            position: relative;
            z-index: 4;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
        }

        .GridView > div {
            overflow-y: scroll; 
        }

        table#MainContent_GridView1 {
            min-width: 600px;
            border-collapse: separate !important;
            border-spacing: 4rem 0;

            font-size: 1.15rem;
        }

        .GridView {
            grid-column: 1 / -1;

            position: relative;
            max-height: 540px;
            overflow-y: hidden;
        }

        .glass-filter,
        .glass-overlay,
        .glass-specular {
            position: absolute;
            inset: 0;
            border-radius: inherit;
        }

        .glass-filter {
            z-index: 1;
            backdrop-filter: blur(4px);
            filter: url(#glass-distortion) saturate(120%) brightness(1.25);
        }

        .glass-overlay {
            z-index: 2;
            background: #ffffff11;
        }

        .glass-specular {
            z-index: 3;
            box-shadow: inset 1px 1px 1px #ffffffaa;
        }
    </style>
    <main>
        <div class="glass-card razred">
            <div class="glass-filter"></div>
            <div class="glass-overlay"></div>
            <div class="glass-specular"></div>
            <div class="glass-content">
                <asp:Label ID="Razred" runat="server" Text="Razred"></asp:Label>
                <asp:DropDownList ID="ddlRazred" runat="server"></asp:DropDownList>
            </div>
        </div>

        <div class="glass-card smena">
            <div class="glass-filter"></div>
            <div class="glass-overlay"></div>
            <div class="glass-specular"></div>
            <div class="glass-content">
                <asp:Label ID="Smena" runat="server" Text="Smena"></asp:Label>
                <asp:DropDownList ID="ddlSmena" runat="server"></asp:DropDownList>
            </div>
        </div>


        <asp:Button ID="btnPrikazi" runat="server" Text="Prikazi raspored" OnClick="btnPrikazi_Click"></asp:Button>

        <div class="GridView">
            <div class="glass-filter"></div>
            <div class="glass-overlay"></div>
            <div class="glass-specular"></div>
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False">
                <Columns>
                    <asp:BoundField DataField="Dan" HeaderText="Dan" />
                    <asp:BoundField DataField="RedniBroj" HeaderText="Redni broj časa" />
                    <asp:BoundField DataField="NazivPredmeta" HeaderText="Naziv predmeta" />
                </Columns>
            </asp:GridView>
        </div>

    </main>
</asp:Content>
