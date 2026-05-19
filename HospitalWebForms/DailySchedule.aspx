<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DailySchedule.aspx.cs" Inherits="HospitalWebForms.DailySchedule" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Günlük Randevu Akışı</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #0f172a; color: #f8fafc; }
    </style>
</head>
<body>
    <div class="container mt-5">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="fw-bold text-warning m-0">📅 Bugünün Muayene Akışı (Doktor Paneli)</h2>
            <a href="Clinics.aspx" class="btn btn-outline-light btn-sm">← Kliniklere Dön</a>
        </div>

        <div class="table-responsive bg-dark p-3 rounded-3 border border-secondary shadow-lg">
            <asp:GridView ID="gvSchedule" runat="server" AutoGenerateColumns="False" CssClass="table table-dark table-striped table-hover align-middle m-0" GridLines="None">
                <Columns>
                    <asp:TemplateField HeaderText="Saat" HeaderStyle-CssClass="table-warning text-dark py-3">
                        <ItemTemplate>
                            <span class="fw-bold text-warning">⏱️ <%# Convert.ToDateTime(Eval("AppointmentDate")).ToString("HH:mm") %></span>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="PatientName" HeaderText="Hasta Adı" HeaderStyle-CssClass="table-warning text-dark py-3" />
                    <asp:BoundField DataField="Complaint" HeaderText="Şikayeti" HeaderStyle-CssClass="table-warning text-dark py-3" />
                    <asp:TemplateField HeaderText="Tıbbi Geçmiş" HeaderStyle-CssClass="text-center table-warning text-dark py-3" ItemStyle-CssClass="text-center">
                        <ItemTemplate>
                            <a href='PatientHistory.aspx?patientId=<%# Eval("PatientID") %>' class="btn btn-info btn-sm px-3 fw-bold text-dark">Kartı Aç 📁</a>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>
</body>
</html>