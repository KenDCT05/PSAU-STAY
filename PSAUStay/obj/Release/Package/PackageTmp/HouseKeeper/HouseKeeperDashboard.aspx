<%@ Page Title="Housekeeper Dashboard" Language="C#" MasterPageFile="~/HouseKeeper/HouseKeeperControl.master" AutoEventWireup="true" CodeBehind="HouseKeeperDashboard.aspx.cs" Inherits="PSAUStay.HouseKeeper.HouseKeeperDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HouseKeeperMainContent" runat="server">
    <style>
        /* Statistics Cards - Admin Theme */
        .stat-card { 
            transition: transform 0.2s ease, box-shadow 0.2s ease; 
            border: none !important; 
            border-radius: 12px; 
            background: white;
            box-shadow: 0 2px 10px rgba(0,0,0,0.08);
            padding: 1rem !important;
        }
        
        .stat-card:hover { 
            transform: translateY(-5px); 
            box-shadow: 0 10px 20px rgba(0,0,0,0.08) !important; 
        }
        
        /* PSAU Color Vertical Bars for Housekeeper Stats - Matching Admin Dashboard */
        .stat-card.rooms-to-clean { border-left: 5px solid #0b6623 !important; }
        .stat-card.completed-today { border-left: 5px solid #0b6623 !important; }
        .stat-card.pending { border-left: 5px solid #ffc107 !important; }
        .stat-card.maintenance { border-left: 5px solid #dc3545 !important; }
        
        /* Additional styling for better visual appeal */
        .stat-card .card-body { padding: 1rem; }
        .stat-card h6 { 
            letter-spacing: 0.5px; 
            color: #000 !important;
            font-weight: 600;
        }
        .stat-card h2 { 
            font-size: 2rem; 
            font-weight: 700; 
            color: #000 !important;
        }
        
        /* Container aligned with table */
        .stats-container {
            max-width: 100%;
            margin: 0 auto;
        }
    </style>
    <script>
        function markCompleted(notificationId) {
            if (confirm('Are you sure you want to mark this notification as completed?')) {
                // You can add AJAX call here to update the database
                alert('Notification ' + notificationId + ' marked as completed');
            }
        }
    </script>
    <div class="container-fluid">
        <!-- Page Header -->
        <div class="row mb-4">
            <div class="col-12">
                <h2 class="mb-1">
                    <i class="bi bi-broom-fill text-success me-2"></i>
                    Housekeeper Dashboard
                </h2>
                <p class="text-muted mb-0">Welcome back! Here's your cleaning overview for today.</p>
            </div>
        </div>

        <!-- Statistics Cards -->
        <div class="row mb-4">
            <div class="stats-container">
                <div class="row">
                    <div class="col-lg-2 col-md-4 mb-3">
                        <div class="card stat-card rooms-to-clean shadow-sm h-100">
                            <div class="card-body">
                                <h6 class="text-muted small text-uppercase fw-bold">Today's Notifications</h6>
                                <h2 class="mb-0 fw-bold" id="todayCount">0</h2>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-2 col-md-4 mb-3">
                        <div class="card stat-card completed-today shadow-sm h-100">
                            <div class="card-body">
                                <h6 class="text-muted small text-uppercase fw-bold">Pending</h6>
                                <h2 class="mb-0 fw-bold" id="pendingCount">0</h2>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-2 col-md-4 mb-3">
                        <div class="card stat-card pending shadow-sm h-100">
                            <div class="card-body">
                                <h6 class="text-muted small text-uppercase fw-bold">Completed</h6>
                                <h2 class="mb-0 fw-bold" id="completedCount">0</h2>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-2 col-md-4 mb-3">
                        <div class="card stat-card maintenance shadow-sm h-100">
                            <div class="card-body">
                                <h6 class="text-muted small text-uppercase fw-bold">Maintenance</h6>
                                <h2 class="mb-0 fw-bold" id="maintenanceCount">0</h2>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-2 col-md-4 mb-3">
                        <div class="card stat-card rooms-to-clean shadow-sm h-100">
                            <div class="card-body">
                                <h6 class="text-muted small text-uppercase fw-bold">Deep Cleaning</h6>
                                <h2 class="mb-0 fw-bold" id="deepCleaningCount">0</h2>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-2 col-md-4 mb-3">
                        <div class="card stat-card completed-today shadow-sm h-100">
                            <div class="card-body">
                                <h6 class="text-muted small text-uppercase fw-bold">Regular Cleaning</h6>
                                <h2 class="mb-0 fw-bold" id="regularCleaningCount">0</h2>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="row">
            <!-- Housekeeping Notifications -->
            <div class="col-12 mb-4">
                <div class="card border-0 shadow-sm">
                    <div class="card-header bg-white py-3 border-0">
                        <div class="d-flex justify-content-between align-items-center">
                            <h5 class="mb-0 fw-bold">
                                <i class="bi bi-bell-fill text-warning me-2"></i>
                                Housekeeping Notifications
                            </h5>
                            <span class="badge bg-primary" id="notificationCount">0</span>
                        </div>
                    </div>
                    <div class="card-body p-0">
                        <div class="table-responsive">
                            <asp:GridView ID="gvNotifications" runat="server" AutoGenerateColumns="False" 
                                CssClass="table table-hover mb-0" GridLines="None" EmptyDataText="No pending notifications."
                                OnRowCommand="gvNotifications_RowCommand">
                                <Columns>
                                    <asp:BoundField DataField="RoomDisplay" HeaderText="Room" />
                                    <asp:TemplateField HeaderText="Issue">
                                        <ItemTemplate>
                                            <div class="d-flex align-items-center">
                                                <i class="bi bi-exclamation-triangle text-warning me-2"></i>
                                                <span><%# Eval("Issue") %></span>
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Status">
                                        <ItemTemplate>
                                            <span class="badge bg-<%# Eval("StatusClass") %>">
                                                <%# Eval("Status") %>
                                            </span>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:BoundField DataField="DateCreated" HeaderText="Received" DataFormatString="{0:MMM dd, yyyy HH:mm}" />
                                    <asp:TemplateField HeaderText="Action">
                                        <ItemTemplate>
                                            <asp:LinkButton ID="btnComplete" runat="server" CssClass="btn btn-sm btn-success me-1" 
                                                CommandName="Complete" CommandArgument='<%# Eval("NotificationID") %>'>
                                                <i class="bi bi-check-circle"></i> Complete
                                            </asp:LinkButton>
                                            <asp:LinkButton ID="btnDelete" runat="server" CssClass="btn btn-sm btn-danger" 
                                                CommandName="DeleteNotification" CommandArgument='<%# Eval("NotificationID") %>'
                                                OnClientClick="return confirm('Are you sure you want to delete this notification?');">
                                                <i class="bi bi-trash"></i> Delete
                                            </asp:LinkButton>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                            </asp:GridView>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Housekeeping History -->
        <div class="row">
            <div class="col-12 mb-4">
                <div class="card border-0 shadow-sm">
                    <div class="card-header bg-white py-3 border-0">
                        <div class="d-flex justify-content-between align-items-center">
                            <h5 class="mb-0 fw-bold">
                                <i class="bi bi-clock-history text-info me-2"></i>
                                Housekeeping History
                            </h5>
                            <span class="badge bg-info" id="historyCount">0</span>
                        </div>
                    </div>
                    <div class="card-body p-0">
                        <div class="table-responsive">
                            <asp:GridView ID="gvHistory" runat="server" AutoGenerateColumns="False" 
                                CssClass="table table-hover mb-0" GridLines="None" EmptyDataText="No history records found.">
                                <Columns>
                                    <asp:BoundField DataField="RoomDisplay" HeaderText="Room" />
                                    <asp:TemplateField HeaderText="Issue">
                                        <ItemTemplate>
                                            <div class="d-flex align-items-center">
                                                <i class="bi bi-check-circle text-success me-2"></i>
                                                <span><%# Eval("Issue") %></span>
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Status">
                                        <ItemTemplate>
                                            <span class="badge bg-success">
                                                <%# Eval("Status") %>
                                            </span>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:BoundField DataField="CompletedDate" HeaderText="Completed" DataFormatString="{0:MMM dd, yyyy HH:mm}" />
                                    <asp:BoundField DataField="CompletedBy" HeaderText="Completed By" />
                                </Columns>
                            </asp:GridView>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
