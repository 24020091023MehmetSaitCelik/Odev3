<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Şehir Rehberi & Gezi Rotası</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #121212; color: #e0e0e0; }
        .card-custom {
            background-color: #1e1e1e;
            border: 1px solid #2d2d2d;
            transition: transform 0.2s, box-shadow 0.2s;
        }
        .card-custom:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 20px rgba(13, 110, 253, 0.3);
            border-color: #0d6efd;
        }
    </style>
</head>
<body>

    <nav class="navbar navbar-dark bg-dark shadow mb-4">
        <div class="container">
            <a class="navbar-brand text-primary fw-bold fs-3" href="cities">🌍 ŞEHİR REHBERİ</a>
        </div>
    </nav>

    <div class="container">
        <div class="card bg-dark text-white p-4 mb-4 border-secondary">
            <h5 class="fw-bold text-primary mb-3">Keşfetmeye Başla</h5>
            <form action="filter" method="get" class="row g-3">
                <div class="col-md-5">
                    <label class="form-label small text-secondary">Bölge Seçin</label>
                    <input type="text" name="region" class="form-control bg-secondary text-white border-0" placeholder="Örn: Marmara, Ege...">
                </div>
                <div class="col-md-5">
                    <label class="form-label small text-secondary">Mekan Türü</label>
                    <select name="type" class="form-select bg-secondary text-white border-0">
                        <option value="">Tümü</option>
                        <option value="Müze">Müze</option>
                        <option value="Park">Park</option>
                        <option value="Restoran">Restoran</option>
                    </select>
                </div>
                <div class="col-md-2 d-flex align-items-end">
                    <button type="submit" class="btn btn-primary w-100">Filtrele</button>
                </div>
            </form>
        </div>

        <h2 class="fw-bold mb-4">Popüler Şehirler</h2>
        <div class="row row-cols-1 row-cols-md-3 g-4">
            <c:forEach var="city" items="${cities}">
                <div class="col">
                    <div class="card h-100 card-custom text-white rounded-3">
                        <div class="card-body d-flex flex-column">
                            <span class="badge bg-primary align-self-start mb-2">${city.bolge}</span>
                            <h4 class="card-title fw-bold">${city.sehir_adi}</h4>
                            <p class="text-secondary small mb-4">Nüfus: ${city.nufus}</p>
                            <div class="mt-auto">
                                <a href="city-detail?cityId=${city.id}" class="btn btn-outline-primary btn-sm w-100">Şehri Keşfet →</a>
                            </div>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>