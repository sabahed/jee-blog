package dao;

import java.sql.*;
import java.util.*;
import model.Comment;
import utils.DBConnection;

public class CommentDAO {

    // ===============================
    // ADD COMMENT (TOP-LEVEL)
    // ===============================
    public static void addComment(Comment comment) {
        try (Connection conn = DBConnection.getConnection()) {
            // Always use the simpler query that works with old databases
            String sql = "INSERT INTO comments(content, user_id, article_id) VALUES(?,?,?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, comment.getContent());
            ps.setInt(2, comment.getUserId());
            ps.setInt(3, comment.getArticleId());
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // ===============================
    // GET COMMENTS BY ARTICLE (WITH REPLIES)
    // ===============================
    public static List<Comment> getCommentsByArticle(int articleId) {
        List<Comment> list = new ArrayList<>();
        Map<Integer, Comment> commentMap = new HashMap<>();

        try (Connection conn = DBConnection.getConnection()) {
            // First check if parent_id column exists
            DatabaseMetaData metaData = conn.getMetaData();
            boolean parentIdExists = false;
            try (ResultSet columns = metaData.getColumns(null, null, "comments", "parent_id")) {
                parentIdExists = columns.next();
            } catch (SQLException e) {
                parentIdExists = false;
            }

            String sql;
            if (parentIdExists) {
                sql = """
                    SELECT c.*, u.username, u.role 
                    FROM comments c 
                    JOIN users u ON c.user_id = u.id 
                    WHERE c.article_id = ? 
                    ORDER BY c.created_at ASC
                """;
            } else {
                // Fallback for old database without parent_id
                sql = """
                    SELECT c.id, c.content, c.article_id, c.user_id, c.created_at, u.username, u.role 
                    FROM comments c 
                    JOIN users u ON c.user_id = u.id 
                    WHERE c.article_id = ? 
                    ORDER BY c.created_at ASC
                """;
            }
            
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, articleId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Comment c = new Comment();
                c.setId(rs.getInt("id"));
                c.setContent(rs.getString("content"));
                c.setUserId(rs.getInt("user_id"));
                c.setArticleId(rs.getInt("article_id"));
                
                if (parentIdExists) {
                    try {
                        c.setParentId(rs.getObject("parent_id", Integer.class));
                    } catch (SQLException e) {
                        c.setParentId(null);
                    }
                }
                
                c.setCreatedAt(rs.getTimestamp("created_at"));
                c.setUsername(rs.getString("username"));
                c.setAdmin("ADMIN".equals(rs.getString("role")));
                commentMap.put(c.getId(), c);
            }

            // Organize into parent-child structure
            for (Comment c : commentMap.values()) {
                if (c.getParentId() == null) {
                    list.add(c);
                } else {
                    Comment parent = commentMap.get(c.getParentId());
                    if (parent != null) {
                        parent.getReplies().add(c);
                    }
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // ===============================
    // DELETE COMMENT
    // ===============================
    public static void deleteComment(int id) {
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "DELETE FROM comments WHERE id = ? OR parent_id = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            ps.setInt(2, id);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // ===============================
    // COUNT ALL COMMENTS
    // ===============================
    public static int countAllComments() {
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT COUNT(*) FROM comments";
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
    // COUNT COMMENTS BY ARTICLE
    // ===============================
    public static int countCommentsByArticle(int articleId) {
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT COUNT(*) FROM comments WHERE article_id = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, articleId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }
}
