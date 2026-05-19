<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Doctors.aspx.cs" Inherits="HospitalWebForms.Doctors" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Klinik Doktorları</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #0f172a; color: #f8fafc; }
        .doc-card { background-color: #1e293b; border: 1px solid #334155; }
    </style>
</head>
<body>
    <div class="container mt-5">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="fw-bold text-white m-0">👨‍⚕️ Görevli Hekim Listesi</h2>
            <a href="Clinics.aspx" class="btn btn-outline-light btn-sm">← Kliniklere Dön</a>
        </div>

        <div class="row row-cols-1 row-cols-md-3 g-4">
            <asp:Repeater ID="rptDoctors" runat="server">
                <ItemTemplate>
                    <div class="col">
                        <div class="card h-100 doc-card text-white shadow-sm rounded-3">
                            <div class="card-body p-4 d-flex flex-column">
                                <span class="text-primary small fw-bold"><%# Eval("Title") %></span>
                                <h4 class="fw-bold mb-3"><%# Eval("FullName") %></h4>
                                <div class="mt-auto pt-3 border-top border-secondary d-grid gap-2">
                                    <a href='CreateAppointment.aspx?docId=<%# Eval("ID") %>' class="btn btn-success btn-sm fw-bold">Randevu Al</a>
                                    <a href='DailySchedule.aspx?docId=<%# Eval("ID") %>' class="btn btn-outline-warning btn-sm">Bugünkü Randevu Akışı</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>
</body>
</html>