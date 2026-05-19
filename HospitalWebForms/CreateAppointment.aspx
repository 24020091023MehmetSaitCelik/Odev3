<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CreateAppointment.aspx.cs" Inherits="HospitalWebForms.CreateAppointment" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Randevu Oluştur</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #0f172a; color: #f8fafc; }
        .form-container { background-color: #1e293b; border: 1px solid #334155; border-radius: 12px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container mt-5">
            <div class="row justify-content-center">
                <div class="col-md-7">
                    <div class="form-container p-4 p-md-5 shadow-lg">
                        <h3 class="fw-bold text-success mb-4">📋 Yeni Randevu Girişi (Web Forms)</h3>
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label text-secondary small fw-bold">T.C. Kimlik Numarası</label>
                                <asp:TextBox ID="txtTC" runat="server" CssClass="form-control bg-dark text-white border-secondary" MaxLength="11" Required="true" />
                            </div>
                            <div class="col-md-6">
                                <label class="form-label text-secondary small fw-bold">Hasta Ad Soyad</label>
                                <asp:TextBox ID="txtName" runat="server" CssClass="form-control bg-dark text-white border-secondary" Required="true" />
                            </div>
                            <div class="col-md-6">
                                <label class="form-label text-secondary small fw-bold">Telefon Numarası</label>
                                <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control bg-dark text-white border-secondary" />
                            </div>
                            <div class="col-md-6">
                                <label class="form-label text-secondary small fw-bold">Kan Grubu</label>
                                <asp:TextBox ID="txtBlood" runat="server" CssClass="form-control bg-dark text-white border-secondary" placeholder="Örn: A Rh+" />
                            </div>
                            <div class="col-12">
                                <label class="form-label text-secondary small fw-bold">Randevu Tarihi ve Saati</label>
                                <asp:TextBox ID="txtDate" runat="server" TextMode="DateTimeLocal" CssClass="form-control bg-dark text-white border-secondary" Required="true" />
                            </div>
                            <div class="col-12">
                                <label class="form-label text-secondary small fw-bold">Şikayet Özeti</label>
                                <asp:TextBox ID="txtComplaint" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control bg-dark text-white border-secondary" />
                            </div>
                            <div class="col-12 pt-3">
                                <asp:Button ID="btnSubmit" runat="server" Text="Kaydı Onayla ve Tamamla" CssClass="btn btn-success px-5 fw-bold" OnClick="btnSubmit_Click" />
                                <a href="javascript:history.back()" class="btn btn-outline-secondary">İptal Et</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </form>
</body>
</html>