<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Clinics.aspx.cs" Inherits="HospitalWebForms.Clinics" %>
<!DOCTYPE html>
<html lang="tr">
<head runat="server">
    <meta charset="UTF-8">
    <title>Klinikler</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #0f172a; color: #f8fafc; }
        .table-dark-custom { background-color: #1e293b; color: #f8fafc; border: 1px solid #334155; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container mt-5">
            <div class="card bg-dark text-white border-secondary shadow-lg">
                <div class="card-header bg-gradient bg-primary text-white p-4">
                    <h2 class="fw-bold m-0">🏥 Hastane Klinik Yönetim Sistemi (Web Forms)</h2>
                </div>
                <div class="card-body p-4">
                    <asp:GridView ID="gvClinics" runat="server" AutoGenerateColumns="False" 
                        CssClass="table table-hover align-middle table-dark-custom m-0 rounded-3 overflow-hidden" GridLines="None">
                        <Columns>
                            <asp:BoundField DataField="ClinicName" HeaderText="Klinik Birim Adı" ItemStyle-CssClass="fw-bold text-info py-3 ps-4" HeaderStyle-CssClass="ps-4 text-dark bg-primary" />
                            <asp:BoundField DataField="FloorNo" HeaderText="Bulunduğu Kat" HeaderStyle-CssClass="text-dark bg-primary" />
                            <asp:BoundField DataField="Specialty" HeaderText="Uzmanlık Alanı" HeaderStyle-CssClass="text-dark bg-primary" />
                            <asp:TemplateField HeaderText="İşlemler" HeaderStyle-CssClass="text-center text-dark bg-primary" ItemStyle-CssClass="text-center">
                                <ItemTemplate>
                                    <a href='Doctors.aspx?clinicId=<%# Eval("ID") %>' class="btn btn-primary btn-sm px-4">Doktorları Listele →</a>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
            </div>
        </div>
    </form>
</body>
</html>