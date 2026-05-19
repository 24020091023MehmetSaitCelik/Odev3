<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${place.mekan_adi}</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #121212; color: #e0e0e0; }
        .detail-box { background-color: #1e1e1e; border: 1px solid #2d2d2d; border-radius: 12px; padding: 30px; }
    </style>
</head>
<body>

    <nav class="navbar navbar-dark bg-dark shadow mb-4">
        <div class="container">
            <a class="navbar-brand text-primary fw-bold fs-3" href="cities">🌍 ŞEHİR REHBERİ</a>
        </div>
    </nav>

    <div class="container">
        <div class="detail-box shadow mb-4">
            <span class="badge bg-info mb-2 text-dark fw-bold">${place.tur}</span>
            <h1 class="fw-bold mb-3">${place.mekan_adi}</h1>
            <p class="text-secondary lead fs-6 mb-4">${place.aciklama}</p>
            
            <hr class="border-secondary mb-4">

            <h3 class="fw-bold text-white mb-3">🗓️ Güncel Etkinlik Takvimi</h3>
            <div class="table-responsive">
                <table class="table table-dark table-striped table-hover align-middle border-secondary">
                    <thead>
                        <tr>
                            <th>Etkinlik Adı</th>
                            <th>Düzenlenme Tarihi</th>
                            <th>Giriş / Katılım Ücreti</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:if test="${empty events}">
                            <tr>
                                <td colspan="3" class="text-center text-muted small py-4">Bu mekanda yakın zamanda planlanmış etkinlik bulunmuyor.</td>
                            </tr>
                        </c:if>
                        <c:forEach var="event" items="${events}">
                            <tr>
                                <td class="fw-bold text-info">${event.etkinlik_adi}</td>
                                <td>${event.tarih}</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${event.ucret == 0}">
                                            <span class="badge bg-success">Ücretsiz</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="text-warning fw-bold">${event.ucret} TL</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
            <div class="mt-4">
                <a href="javascript:history.back()" class="btn btn-outline-secondary btn-sm">← Geri Dön</a>
            </div>
        </div>
    </div>

</body>
</html>