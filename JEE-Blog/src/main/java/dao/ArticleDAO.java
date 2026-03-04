package dao;

import java.sql.*;
import java.util.*;

import model.Article;
import utils.DBConnection;

public class ArticleDAO {

    // ===============================
    // ADD ARTICLE
    // ===============================
    public static void addArticle(Article article) {

        try (Connection conn = DBConnection.getConnection()) {

            String sql = """
                INSERT INTO articles(title, content, user_id, category_id)
                VALUES(?,?,?,?)
            """;

            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, article.getTitle());
            ps.setString(2, article.getContent());
            ps.setInt(3, article.getUserId());
            ps.setInt(4, article.getCategoryId());

            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // ===============================
    // GET ALL ARTICLES
    // ===============================
    public static List<Article> getAllArticles() {

        List<Article> list = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection()) {

            String sql = """
                SELECT a.*, 
                       u.username, 
                       c.name AS category_name, 
                       c.semester,
                       (SELECT COUNT(*) FROM comments WHERE article_id = a.id) AS comment_count
                FROM articles a
                JOIN users u ON a.user_id = u.id
                LEFT JOIN categories c ON a.category_id = c.id
                ORDER BY a.id DESC
            """;

            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                list.add(extractArticleFromResultSet(rs));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // ===============================
    // GET ARTICLE BY ID
    // ===============================
    public static Article getArticleById(int id) {

        try (Connection conn = DBConnection.getConnection()) {

            String sql = """
                SELECT a.*, 
                       u.username, 
                       c.name AS category_name, 
                       c.semester
                FROM articles a
                JOIN users u ON a.user_id = u.id
                LEFT JOIN categories c ON a.category_id = c.id
                WHERE a.id = ?
            """;

            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return extractArticleFromResultSet(rs);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }

    // ===============================
    // UPDATE ARTICLE
    // ===============================
    public static void updateArticle(Article article) {

        try (Connection conn = DBConnection.getConnection()) {

            String sql = """
                UPDATE articles
                SET title = ?, content = ?, category_id = ?
                WHERE id = ?
            """;

            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, article.getTitle());
            ps.setString(2, article.getContent());
            ps.setInt(3, article.getCategoryId());
            ps.setInt(4, article.getId());

            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // ===============================
    // DELETE ARTICLE
    // ===============================
    public static void deleteArticle(int id) {

        try (Connection conn = DBConnection.getConnection()) {

            String sql = "DELETE FROM articles WHERE id = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);

            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // ===============================
    // COUNT ARTICLES (Admin)
    // ===============================
    public static int countArticles() {

        try (Connection conn = DBConnection.getConnection()) {

            String sql = "SELECT COUNT(*) FROM articles";
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return rs.getInt(1);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return 0;
    }

    // ===============================
    // PRIVATE EXTRACT METHOD
    // ===============================
    private static Article extractArticleFromResultSet(ResultSet rs) throws SQLException {

        Article a = new Article();

        a.setId(rs.getInt("id"));
        a.setTitle(rs.getString("title"));
        a.setContent(rs.getString("content"));
        a.setUserId(rs.getInt("user_id"));
        a.setCreatedAt(rs.getTimestamp("created_at"));

        a.setUsername(rs.getString("username"));
        a.setCategoryId(rs.getInt("category_id"));
        a.setCategoryName(rs.getString("category_name"));
        a.setSemester(rs.getString("semester"));
        
        // Handle comment_count column (may not exist in all queries)
        try {
            a.setCommentCount(rs.getInt("comment_count"));
        } catch (SQLException e) {
            // Column doesn't exist in this query, ignore
            a.setCommentCount(0);
        }

        return a;
    }
}
