<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="WebApplication5._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <style>


        main {
            width: 50rem;
            display: grid;
            justify-items: center;
            grid-template-columns: 10rem 10rem 1fr;
            gap: 1rem 2rem;
        }

        .glass-card {
            width: 10rem;
            aspect-ratio: 1;
            position: relative;
            border-radius: 0.8rem;
        }

        .glass-content > span {
            font-size: 1.35rem;
        }

        select,
        ::picker(select) {
            appearance: base-select;
        }

        select::picker-icon {
            display: none;
        }

        select {
            outline: none;
            border: none;
            font-size: 1.1rem;
            padding-inline: 1.2rem;
            padding-block: 0.5rem;
            border-radius: 0.8rem;
            backdrop-filter: blur(10px) saturate(120%);
            background-color: #ffffff10;
            border: 1px solid #ffffff20;
            color: #ffffff;
        }

        ::picker(select) {
            background-color: #ffffff20;
            backdrop-filter: blur(10px);
            border: 1px solid #ffffff30;
            box-shadow: none;
            overflow: visible;
            padding-block: 0.6rem;
            border-radius: 0.8rem;

        }

        select:focus {
            outline: none;
            border: 1px solid #ffffff30;
        }

        .glass-content {
            height: 100%;
            position: relative;
            z-index: 4;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            row-gap: 0.6rem;

        }

        .GridView > div:last-child {
            position: relative;
            z-index: 4;
            display: flex;
            justify-content: center;
            overflow-y: scroll;
            height: 40rem;
            scrollbar-width: unset;
            scrollbar-color: rgba(255, 255, 255, 0.4) transparent;
        }

        table#MainContent_GridView1 {
            border-spacing: 4rem 0;
            font-size: 1.25rem;
            border: none;
            width: 100%;
        }

            table#MainContent_GridView1 > tr:first-child {
                font-size: 1.3rem;
                color: antiquewhite;
            }

        tr {
            text-align: center;
            font-weight: 600;
            border-bottom: 1px solid #ffffff22;
        }

        .GridView {
            grid-column: 1 / -1;
            position: relative;
            height: 540px;
            overflow: hidden;
            border-radius: 1rem;
            width: 100%;

        }

        .glass-button {
            position: relative;
            border-radius: 0.8rem;
            transition: .3s;
            width: 20rem;
            height: 3rem;
            display: flex;
            justify-content: center;
            align-items: center;
            text-align: center;
            align-self: end; 
        }



        .glass-button:hover {
            box-shadow: inset 2px 2px 5px #bcbcbc, inset -2px -2px 5px #ffffff, 2px 2px 5px #bcbcbc, -2px -2px 5px #ffffff;
            color: #d6d6d6;
            -webkit-transition: 500ms;
            transition: 500ms;
        }



        .glass-button-content {
            position: relative;
            z-index: 4;
            background: none;
            border: none;
            outline: none;
            color: #ffffff;
        }


        .glass-filter,
        .glass-overlay,
        .glass-specular {
            position: absolute;
            border-radius: inherit;
            inset: 0;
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

        <div class="glass-button">
            <div class="glass-filter"></div>
            <div class="glass-overlay"></div>
            <div class="glass-specular"></div>
            <asp:Button ID="btnPrikazi" runat="server" Text="Prikazi raspored" OnClick="btnPrikazi_Click" CssClass="glass-button-content"></asp:Button>

        </div>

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
