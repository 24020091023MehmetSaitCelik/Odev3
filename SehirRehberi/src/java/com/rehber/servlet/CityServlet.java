package com.rehber.servlet;

import com.rehber.util.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;

@WebServlet({"/cities", "/city-detail", "/place-detail", "/add-place", "/filter"})
public class CityServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String path = request.getServletPath();
        
        try (Connection conn = DBConnection.getConnection()) {
            if (path.equals("/cities") || path.equals("/")) {
                // Şehir Listesi (Ana Sayfa)
                String query = "SELECT * FROM sehirler";
                PreparedStatement ps = conn.prepareStatement(query);
                ResultSet rs = ps.executeQuery();
                request.setAttribute("cities", convertResultSetToList(rs));
                request.getRequestDispatcher("index.jsp").forward(request, response);
                
            } else if (path.equals("/city-detail")) {
                // Şehir Detay (Mekanlar ve Rehberler)
                int cityId = Integer.parseInt(request.getParameter("cityId"));
                
                // Şehir Bilgisi
                PreparedStatement psCity = conn.prepareStatement("SELECT * FROM sehirler WHERE id = ?");
                psCity.setInt(1, cityId);
                ResultSet rsCity = psCity.executeQuery();
                if(rsCity.next()) request.setAttribute("city", convertRowToMap(rsCity));

                // Mekanlar
                PreparedStatement psPlaces = conn.prepareStatement("SELECT * FROM mekanlar WHERE sehir_id = ?");
                psPlaces.setInt(1, cityId);
                request.setAttribute("places", convertResultSetToList(psPlaces.executeQuery()));

                // Rehberler
                PreparedStatement psGuides = conn.prepareStatement(
                    "SELECT r.* FROM rehberler r JOIN sehir_rehber_eslesme e ON r.id = e.rehber_id WHERE e.sehir_id = ?");
                psGuides.setInt(1, cityId);
                request.setAttribute("guides", convertResultSetToList(psGuides.executeQuery()));

                request.getRequestDispatcher("city-detail.jsp").forward(request, response);

            } else if (path.equals("/place-detail")) {
                // Mekan Detay ve Etkinlikler
                int placeId = Integer.parseInt(request.getParameter("placeId"));

                PreparedStatement psPlace = conn.prepareStatement("SELECT * FROM mekanlar WHERE id = ?");
                psPlace.setInt(1, placeId);
                ResultSet rsPlace = psPlace.executeQuery();
                if(rsPlace.next()) request.setAttribute("place", convertRowToMap(rsPlace));

                PreparedStatement psEvents = conn.prepareStatement("SELECT * FROM etkinlikler WHERE mekan_id = ?");
                psEvents.setInt(1, placeId);
                request.setAttribute("events", convertResultSetToList(psEvents.executeQuery()));

                request.getRequestDispatcher("place-detail.jsp").forward(request, response);

            } else if (path.equals("/filter")) {
                // Arama ve Filtreleme
                String region = request.getParameter("region");
                String type = request.getParameter("type");
                
                String query = "SELECT m.*, s.sehir_adi, s.bolge FROM mekanlar m JOIN sehirler s ON m.sehir_id = s.id WHERE 1=1";
                if (region != null && !region.isEmpty()) query += " AND s.bolge = '" + region + "'";
                if (type != null && !type.isEmpty()) query += " AND m.tur = '" + type + "'";

                Statement stmt = conn.createStatement();
                request.setAttribute("results", convertResultSetToList(stmt.executeQuery(query)));
                request.getRequestDispatcher("filter.jsp").forward(request, response);
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Yeni Mekan Ekleme Formu İşleme
        int cityId = Integer.parseInt(request.getParameter("cityId"));
        String name = request.getParameter("placeName");
        String description = request.getParameter("description");
        String type = request.getParameter("type");

        try (Connection conn = DBConnection.getConnection()) {
            PreparedStatement ps = conn.prepareStatement("INSERT INTO mekanlar (sehir_id, mekan_adi, aciklama, tur) VALUES (?, ?, ?, ?)");
            ps.setInt(1, cityId);
            ps.setString(2, name);
            ps.setString(3, description);
            ps.setString(4, type);
            ps.executeUpdate();
            response.sendRedirect("city-detail?cityId=" + cityId);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    // Yardımcı Dönüştürücüler (Kodu kısaltmak ve mimariyi temiz tutmak için)
    private ArrayList<Map<String, Object>> convertResultSetToList(ResultSet rs) throws SQLException {
        ResultSetMetaData md = rs.getMetaData();
        int columns = md.getColumnCount();
        ArrayList<Map<String, Object>> list = new ArrayList<>();
        while (rs.next()) {
            list.add(convertRowToMap(rs));
        }
        return list;
    }

    private Map<String, Object> convertRowToMap(ResultSet rs) throws SQLException {
        ResultSetMetaData md = rs.getMetaData();
        int columns = md.getColumnCount();
        Map<String, Object> row = new HashMap<>(columns);
        for (int i = 1; i <= columns; ++i) {
            row.put(md.getColumnName(i), rs.getObject(i));
        }
        return row;
    }
}