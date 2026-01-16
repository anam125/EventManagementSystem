<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="EventManagementSystem._Default" %>

<asp:Content ID="Content" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Welcome to Our Event Management System</h2>

    <div class="event-grid">
        <!-- Event Tile 1 -->
        <div class="event-tile">
            <img src="https://cdn.prod.website-files.com/61cee5ec4d566db869eca133/6489ae03fc79947001d8fd7d_product-school-dJICd7b_LlE-unsplash%20(1).jpg" class="event-img" />
            <div class="event-details">
                <h3 class="event-title">Tech Conference 2025</h3>
                <p class="event-date"><i class="fas fa-calendar-alt"></i>June 20, 2025</p>
                <p class="event-location"><i class="fas fa-map-marker-alt"></i>New York</p>
                <p class="event-desc">Meet top minds in technology and innovation.</p>
            </div>
        </div>

        <!-- Event Tile 2 -->
        <div class="event-tile">
            <img src="http://t0.gstatic.com/images?q=tbn:ANd9GcSwqtCJhvT5iGRerSIvsk612gcAGNgQUDRYpOvh_3Dz_JYvdFSj" class="event-img" />
            <div class="event-details">
                <h3 class="event-title">Sports Event</h3>
                <p class="event-date"><i class="fas fa-calendar-alt"></i>July 12, 2025</p>
                <p class="event-location"><i class="fas fa-map-marker-alt"></i>London</p>
                <p class="event-desc">A celebration of UX/UI design and creativity.</p>
            </div>
        </div>

        <!-- Event Tile 3 -->
        <div class="event-tile">
            <img src="https://cdn.prod.website-files.com/61cee5ec4d566db869eca133/6489af8dce882e8d4b6a4ad7_university-gd02e8d18a_1280%20(1).jpg" class="event-img" />
            <div class="event-details">
                <h3 class="event-title">Startup Pitch Night</h3>
                <p class="event-date"><i class="fas fa-calendar-alt"></i>August 5, 2025</p>
                <p class="event-location"><i class="fas fa-map-marker-alt"></i>San Francisco</p>
                <p class="event-desc">Startups pitch their vision to investors.</p>
            </div>
        </div>
    </div>
    <div class="event-grid">
    <!-- Event Tile 1 -->
    <div class="event-tile">
        <img src="https://app.affine.pro/api/workspaces/qf73AF6vzWphbTJdN7KiX/blobs/V9aVjknDYPDCgfBxTcs0EE6qUeyxWy8wZ1CUzsm2540=" class="event-img" />
        <div class="event-details">
            <h3 class="event-title">IT Exibition 2025</h3>
            <p class="event-date"><i class="fas fa-calendar-alt"></i>August 20, 2025</p>
            <p class="event-location"><i class="fas fa-map-marker-alt"></i>New York</p>
            <p class="event-desc">Meet top minds in technology and innovation.</p>
        </div>
    </div>

    <!-- Event Tile 2 -->
    <div class="event-tile">
        <img src="https://cdn.prod.website-files.com/61cee5ec4d566db869eca133/6489b56c7191d410ee79892c_teemu-paananen-bzdhc5b3Bxs-unsplash%20(1).jpg" class="event-img" />
        <div class="event-details">
            <h3 class="event-title">Design Summit</h3>
            <p class="event-date"><i class="fas fa-calendar-alt"></i>September 12, 2025</p>
            <p class="event-location"><i class="fas fa-map-marker-alt"></i>London</p>
            <p class="event-desc">A celebration of UX/UI design and creativity.</p>
        </div>
    </div>

    <!-- Event Tile 3 -->
    <div class="event-tile">
        <img src="http://t1.gstatic.com/images?q=tbn:ANd9GcRy_5yzQwiNuYfNpiYW5hprtuCZ_Y_BgBHKyi69K9ZD0jvOgDwC" class="event-img" />
        <div class="event-details">
            <h3 class="event-title">Music Festival</h3>
            <p class="event-date"><i class="fas fa-calendar-alt"></i>December 5, 2025</p>
            <p class="event-location"><i class="fas fa-map-marker-alt"></i>San Francisco</p>
            <p class="event-desc">Startups pitch their vision to investors.</p>
        </div>
    </div>
</div>
</asp:Content>
