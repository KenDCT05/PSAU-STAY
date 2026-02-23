<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SimpleUploadTest.aspx.cs" Inherits="PSAUStay.SimpleUploadTest" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Simple Upload Test</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h2>Simple Upload Test</h2>
            <asp:FileUpload ID="FileUpload1" runat="server" />
            <asp:Button ID="btnTest" runat="server" Text="Test Upload" OnClick="btnTest_Click" />
            <br /><br />
            <asp:Label ID="lblResult" runat="server" Text=""></asp:Label>
        </div>
    </form>
</body>
</html>
