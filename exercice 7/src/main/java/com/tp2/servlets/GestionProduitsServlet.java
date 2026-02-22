package com.tp2.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import com.tp2.beans.Produit;

@WebServlet("/GestionProduits")
public class GestionProduitsServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private static int idCounter = 3;
    // doGet handles displaying the list and deleting
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        
        // 1. Get the list from session or create it if it doesn't exist
        List<Produit> produits = (List<Produit>) session.getAttribute("listeProduits");
        if (produits == null) {
            produits = new ArrayList<>();
            
            produits.add(new Produit(1, "Clavier", 250.0));
            produits.add(new Produit(2, "Ecran", 1500.0));
            session.setAttribute("listeProduits", produits);
        }

        // 2. Handle deletion logic
        String action = request.getParameter("action");
        String idParam = request.getParameter("id");
        if ("delete".equals(action) && idParam != null) {
            int idToDelete = Integer.parseInt(idParam);
            produits.removeIf(p -> p.getId() == idToDelete);
        }

        // 3. Forward to the JSP page
        request.getRequestDispatcher("listeProduits.jsp").forward(request, response);
    }

    // doPost handles adding a new product
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        List<Produit> produits = (List<Produit>) session.getAttribute("listeProduits");

        try {
            // Get data from the form
            String nom = request.getParameter("nom");
            double prix = Double.parseDouble(request.getParameter("prix"));

            // Add new product to the list
            produits.add(new Produit(idCounter++, nom, prix));
        } catch (Exception e) {
            request.setAttribute("erreur", "Invalid input! Please check ID and Price.");
        }

        // Redirect back to the GET method to refresh the table
        response.sendRedirect("GestionProduits");
    }
}