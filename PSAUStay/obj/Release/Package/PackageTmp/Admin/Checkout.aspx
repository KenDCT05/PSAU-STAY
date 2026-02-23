<%@ Page Title="Guest Checkout" Language="C#" MasterPageFile="~/AdminControl.master" AutoEventWireup="true" CodeBehind="Checkout.aspx.cs" Inherits="PSAUStay.Admin.Checkout" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminMainContent" runat="server">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    <%-- Hidden inputs for communication between JS and Server --%>
    <asp:HiddenField ID="hfSelectedID" runat="server" />
    <asp:HiddenField ID="hfActionType" runat="server" />
    <asp:Button ID="btnHiddenConfirm" runat="server" OnClick="btnConfirmAction_Click" Style="display:none;" />

    <div class="container-fluid py-4">
        <%-- Header Section --%>
        <div class="row mb-4">
            <div class="col">
                <h2 class="fw-bold" style="color: #157347;">Process Checkout</h2>
                <p class="text-muted">Manage departing guests and finalize room availability.</p>
            </div>
        </div>

        <%-- Search and Filter Card --%>
        <div class="card border-0 shadow-sm mb-4">
            <div class="card-body">
                <div class="row align-items-end g-3">
                    <div class="col-md-6">
                        <label class="form-label small fw-bold text-uppercase text-muted">Search Guest or Room</label>
                        <div class="input-group">
                            <span class="input-group-text bg-white border-end-0"><i class="bi bi-search"></i></span>
                            <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control border-start-0" placeholder="Enter guest name or room..."></asp:TextBox>
                        </div>
                    </div>
                    <div class="col-md-auto">
                        <asp:Button ID="btnSearch" runat="server" Text="Filter Results" CssClass="btn btn-success px-4 fw-bold" OnClick="btnSearch_Click" />
                        <asp:LinkButton ID="btnClear" runat="server" CssClass="btn btn-outline-secondary px-3" OnClick="btnClear_Click">Clear</asp:LinkButton>
                    </div>
                </div>
            </div>
        </div>

        <%-- Active Stays Grid --%>
        <div class="card border-0 shadow-sm">
            <div class="card-header bg-white py-3 border-0">
                <h5 class="mb-0 fw-bold">Active Approved Stays</h5>
            </div>
            <div class="card-body p-0">
                <dx:ASPxGridView ID="gvCheckout" runat="server" AutoGenerateColumns="False" 
                    KeyFieldName="CombinedID" Width="100%" Theme="MaterialCompact" 
                    OnDataBinding="gvCheckout_DataBinding">
                    <Columns>
                        <dx:GridViewDataTextColumn FieldName="FullName" Caption="Guest Name" />
                        <dx:GridViewDataTextColumn FieldName="Email" Caption="Email" />
                        <dx:GridViewDataTextColumn FieldName="Contact" Caption="Contact Number" />
                        <dx:GridViewDataTextColumn FieldName="RoomName" Caption="Room" />
                        <dx:GridViewDataDateColumn FieldName="CheckInDate" Caption="Check-In" PropertiesDateEdit-DisplayFormatString="MMM dd, yyyy" />
                        <dx:GridViewDataDateColumn FieldName="CheckOutDate" Caption="Check-Out" PropertiesDateEdit-DisplayFormatString="MMM dd, yyyy" />
                        <dx:GridViewDataTextColumn FieldName="Source" Caption="Booking Type">
                             <DataItemTemplate>
                                <span class='badge bg-light text-dark border'><%# Eval("Source") %></span>
                            </DataItemTemplate>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataColumn Caption="Action" Width="150px">
                            <DataItemTemplate>
                                <button type="button" class="btn btn-sm btn-primary w-100 fw-bold" 
                                    data-id='<%# Eval("Source") + "|" + Eval("ID") %>' 
                                    data-guest='<%# Eval("FullName") %>'
                                    data-room='<%# Eval("RoomName") %>'
                                    data-action="Checkout"
                                    onclick="confirmAction(this)">
                                    <i class="bi bi-box-arrow-right"></i> Check-out
                                </button>
                            </DataItemTemplate>
                        </dx:GridViewDataColumn>
                    </Columns>
                    <SettingsPager PageSize="10" />
                    <SettingsText EmptyDataRow="No active approved stays found." />
                </dx:ASPxGridView>
            </div>
        </div>
    </div>

    <script type="text/javascript">
        function confirmAction(button) {
            var id = button.getAttribute('data-id');
            var guest = button.getAttribute('data-guest');
            var room = button.getAttribute('data-room');
            var action = button.getAttribute('data-action');
            
            Swal.fire({
                title: 'Process Guest Checkout?',
                text: "Are you sure you want to check out " + guest + " from " + room + "? The room will be marked as available.",
                icon: 'question',
                showCancelButton: true,
                confirmButtonColor: '#198754',
                cancelButtonColor: '#6c757d',
                confirmButtonText: 'Yes, Check-out',
                cancelButtonText: 'Cancel'
            }).then((result) => {
                if (result.isConfirmed) {
                    // Update hidden fields
                    document.getElementById('<%= hfSelectedID.ClientID %>').value = id;
                    document.getElementById('<%= hfActionType.ClientID %>').value = action;
                    
                    // Fire the server-side event
                    document.getElementById('<%= btnHiddenConfirm.ClientID %>').click();
                }
            });
        }
    </script>
</asp:Content>