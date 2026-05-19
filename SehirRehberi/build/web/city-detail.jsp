<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${city.sehir_adi} Detayı</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #121212; color: #e0e0e0; }
        .section-box { background-color: #1e1e1e; border: 1px solid #2d2d2d; border-radius: 10px; padding: 20px; }
    </style>
</head>
<body>

    <nav class="navbar navbar-dark bg-dark shadow mb-4">
        <div class="container">
            <a class="navbar-brand text-primary fw-bold fs-3" href="cities">🌍 ŞEHİR REHBERİ</a>
            <a href="cities" class="btn btn-outline-light btn-sm">← Şehirlere Dön</a>
        </div>
    </nav>

    <div class="container">
        <div class="jumbotron p-5 mb-4 bg-dark rounded-3 border border-secondary text-white">
            <h1 class="display-4 fw-bold">${city.sehir_adi}</h1>
            <p class="lead text-secondary">${city.bolge} Bölgesi | Güncel Nüfus: ${city.nufus}</p>
        </div>

        <div class="row g-4">
            <div class="col-md-8">
                <div class="section-box h-100">
                    <h3 class="fw-bold text-primary mb-3">📌 Gezilecek Yerler</h3>
                    <div class="list-group list-group-flush">
                        <c:if test="${empty places}">
                            <p class="text-muted small">Bu şehre henüz bir mekan eklenmemiş.</p>
                        </c:if>
                        <c:forEach var="place" items="${places}">
                            <a href="place-detail?placeId=${place.id}" class="list-group-item list-group-item-action bg-transparent text-white border-secondary d-flex justify-content-between align-items-center px-0">
                                <div>
                                    <h6 class="mb-0 fw-bold text-info">${place.mekan_adi}</h6>
                                    <small class="text-secondary">${place.aciklama}</small>
                                </div>
                                <span class="badge bg-secondary">${place.tur}</span>
                            </a>
                        </c:forEach>
                    </div>
                </div>
            </div>

            <div class="col-md-4">
                <div class="section-box h-100">
                    <h3 class="fw-bold text-success mb-3">🗺️ Görevli Rehberler</h3>
                    <div class="list-group list-group-flush">
                        <c:if test="${empty guides}">
                            <p class="text-muted small">Bu şehirde kayıtlı rehber bulunmuyor.</p>
                        </c:if>
                        <c:forEach var="guide" items="${guides}">
                            <div class="list-group-item bg-transparent text-white border-secondary px-0 py-3">
                                <h6 class="mb-1 fw-bold">${guide.rehber_adi}</h6>
                                <p class="mb-1 small text-secondary">Uzmanlık: ${guide.uzmanlik_alani}</p>
                                <small class="text-success">📞 ${guide.iletisim}</small>
                            </div>
                        </c:forEach>
                    </div>
                </div>
            </div>
        </div>

        <div class="section-box mt-4 mb-5 border-warning">
            <h4 class="fw-bold text-warning mb-3">➕ Bu Şehre Yeni Mekan Öner</h4>
            <form action="add-place" method="post" class="row g-3">
                <input type="hidden" name="cityId" value="${city.id}">
                <div class="col-md-6">
                    <label class="form-label small">Mekan Adı</label>
                    <input type="text" name="placeName" class="form-control bg-dark text-white border-secondary" required>
                </div>
                <div class="col-md-6">
                    <label class="form-label small">Mekan Türü</label>
                    <select name="type" class="form-select bg-dark text-white border-secondary">
                        <option value="Müze">Müze</option>
                        <option value="Park">Park</option>
                        <option value="Restoran">Restoran</option>
                    </select>
                </div>
                <div class="col-12">
                    <label class="form-label small">Mekan Açıklaması</label>
                    <textarea name="description" class="form-control bg-dark text-white border-secondary" rows="3"></textarea>
                </div>
                <div class="col-12">
                    <button type="submit" class="btn btn-warning px-4">Mekanı Kaydet</button>
                </div>
            </form>
        </div>
    </div>

</body>
</html>