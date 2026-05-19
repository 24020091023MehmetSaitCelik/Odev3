<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PatientHistory.aspx.cs" Inherits="HospitalWebForms.PatientHistory" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Hasta Geçmişi</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #0f172a; color: #f8fafc; }
        .history-item { background-color: #1e293b; border-left: 4px solid #3b82f6; border-radius: 0 8px 8px 0; }
    </style>
</head>
<body>
    <div class="container mt-5">
        <div class="card bg-dark text-white border-secondary mb-4 p-4 shadow">
            <h3 class="fw-bold text-info mb-1">📋 Hasta Tıbbi Kartı: <asp:Literal ID="litPatientName" runat="server" /></h3>
            <p class="text-secondary m-0 small">
                T.C.: <asp:Literal ID="litTC" runat="server" /> | 
                Kan Grubu: <span class="text-danger fw-bold"><asp:Literal ID="litBlood" runat="server" /></span>
            </p>
        </div>

        <h4 class="fw-bold mb-3">🗂️ Geçmiş Muayene ve Reçete Akışı</h4>

        <asp:Repeater ID="rptHistory" runat="server">
            <ItemTemplate>
                <div class="history-item p-4 mb-3 text-white shadow-sm">
                    <div class="d-flex justify-content-between align-items-center mb-2">
                        <h6 class="m-0 fw-bold text-primary">👨‍⚕️ Hekim: <%# Eval("DoctorName") %></h6>
                        <span class="badge bg-secondary">📅 <%# Convert.ToDateTime(Eval("AppointmentDate")).ToString("dd/MM/yyyy HH:mm") %></span>
                    </div>
                    <p class="mb-2 text-secondary small"><strong>Şikayet:</strong> <%# Eval("Complaint") %></p>
                    <div class="p-3 bg-black bg-opacity-20 rounded border border-secondary mt-2">
                        <span class="small fw-bold text-danger d-block mb-1">💊 E-Reçete İlaç Listesi:</span>
                        <p class="m-0 small text-light"><%# Eval("MedicationList") == DBNull.Value ? "İlaç yazılmadı." : Eval("MedicationList") %></p>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
        
        <a href="Clinics.aspx" class="btn btn-outline-light btn-sm mt-3">← Ana Menüye Dön</a>
    </div>
</body>
</html>