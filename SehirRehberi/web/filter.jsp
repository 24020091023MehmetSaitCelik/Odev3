<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Arama Sonuçları</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #121212; color: #e0e0e0; }
    </style>
</head>
<body>

    <nav class="navbar navbar-dark bg-dark shadow mb-4">
        <div class="container">
            <a class="navbar-brand text-primary fw-bold fs-3" href="cities">🌍 ŞEHİR REHBERİ</a>
            <a href="cities" class="btn btn-outline-light btn-sm">← Ana Sayfaya Dön</a>
        </div>
    </nav>

    <div class="container">
        <h2 class="fw-bold mb-4">Filtrelenmiş Arama Sonuçları</h2>
        
        <div class="table-responsive bg-dark p-3 rounded-3 border border-secondary shadow">
            <table class="table table-dark table-hover align-middle">
                <thead>
                    <tr>
                        <th>Mekan Adı</th>
                        <th>Tür</th>
                        <th>Bulunduğu Şehir</th>
                        <th>Bölge</th>
                    </tr>
                </thead>
                <tbody>
                    <c:if test="${empty results}">
                        <tr>
                            <td colspan="4" class="text-center text-warning py-4">Kriterlerinize uygun hiçbir mekan veya rota eşleşmedi.</td>
                        </tr>
                    </c:if>
                    <c:forEach var="item" items="${results}">
                        <tr>
                            <td><a href="place-detail?placeId=${item.id}" class="text-info fw-bold text-decoration-none">${item.mekan_adi}</a></td>
                            <td><span class="badge bg-secondary">${item.tur}</span></td>
                            <td>${item.sehir_adi}</td>
                            <td>${item.bolge}</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>

</body>
</html>