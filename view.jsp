<%@ page import="java.sql.*" %>

<html>
    <head>
        <title>
            SMS App
        </title>
        <link rel = "stylesheet" href = "mystyle.css"/>
    </head>
    <body>
        <div class ="nav">
            <a href="index.jsp">Home</a>
            <a href="view.jsp">View</a>
        </div>
        <h1>View Page</h1>

            <%
                if(request.getParameter("r")!=null)
                {
                    int rno = Integer.parseInt(request.getParameter("r"));
                    
                try
                {
                    DriverManager.registerDriver(new com.mysql.cj.jdbc.Driver());
                    String url = "jdbc:mysql://localhost:3306/sms261226";
                    Connection con = DriverManager.getConnection(url,"root","ABC123");
                    String sql = "delete from student where rno = ?";

                    PreparedStatement pst = con.prepareStatement(sql);
                    pst.setInt(1,rno);
                    pst.executeUpdate();
                    out.println("Deleted");
                    con.close();
                }
                catch(SQLException e)
                {
                    out.println("sql issue "+ e);
                }
                catch(Exception e)
                {
                    out.println(" issue "+ e);
                }
            }
            %>
            <table border = "3">
                <thead>
                    <tr>
                        <th>Rno</th>
                        <th>Name</th>
                        <th>Marks</th>
                        <th>Delete</th>
                        <th>Edit</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                    try
                    {
                    DriverManager.registerDriver(new com.mysql.cj.jdbc.Driver());
                    String url = "jdbc:mysql://sql12.freesqldatabase.com:3306/sql12843166";
                    Connection con = DriverManager.getConnection(url,"sql12843166","Y6YVEqgAyY");
                    String sql = "select rno,name, marks from student";

                    PreparedStatement pst = con.prepareStatement(sql);
                    ResultSet rs = pst.executeQuery();
                    while(rs.next())
                    {
                        int rno = rs.getInt(1);
                        String name = rs.getString(2);
                        int marks = rs.getInt(3);
                    %>
                        <tr>
                            <td><%=rno%></td>
                            <td><%=name%></td>
                            <td><%=marks%></td>
                            <td><a href="?r=<%=rno%>"onclick = "return confirm('are you sure?')">Delete</a></td>
                            <td><a href="./edit.jsp?r=<%=rno%>&n=<%=name%>&m=<%=marks%>">Edit</a></td>
                        </tr>
                    <%
                    }
                    rs.close();
                    con.close();
                }
                catch(SQLException e)
                {
                    out.println("sql issue "+ e);
                }
                catch(Exception e)
                {
                    out.println(" issue "+ e);
                }
            
            %>
 
                </tbody>
            </table>
    </body>
</html>