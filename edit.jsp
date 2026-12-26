<%@ page import="java.sql.*" %>
<%@ page import="java.time.*" %>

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

        <%
            int arno = Integer.parseInt(request.getParameter("r"));
            String aname = request.getParameter("n");
            int amarks = Integer.parseInt(request.getParameter("m"));
        %>
        <h1>Update Page</h1>
        <form method="POST">
            <input type="number"
            name = "rno"
            placeholder="Enter Roll Number"
            required
            min = 1
            readonly
            value="<%=arno%>"
            />
            <br/>
            <br/>
            <input type="text"
            name = "name"
            placeholder="Enter Name"
            required
            value="<%=aname%>"
            />
            <br/>
            <br/>
            <input type="number"
            name = "marks"
            placeholder="Enter Marks"
            required
            min = 0
            max = 100
            style="width: 400px;"
            value="<%=amarks%>"
            />
            <br/>
            <br/>
            <input type="submit"
            name = "btn"
            value="Update Student"
            />
            </form>

            <%
                if(request.getParameter("btn")!=null)
                {
                    int rno = Integer.parseInt(request.getParameter("rno"));
                    String name = request.getParameter("name");
                    int marks = Integer.parseInt(request.getParameter("marks"));                    
                try
                {
                    DriverManager.registerDriver(new com.mysql.cj.jdbc.Driver());
                    String url = "jdbc:mysql://sql12.freesqldatabase.com:3306/sql12843166";
                    Connection con = DriverManager.getConnection(url,"sql12843166","Y6YVEqgAyY");
                    String sql = "update student set name = ?,marks = ? where rno = ? ";

                    PreparedStatement pst = con.prepareStatement(sql);
                    pst.setString(1,name);
                    pst.setInt(2,marks);
                    pst.setInt(3,rno);
                    pst.executeUpdate();
                    response.sendRedirect("view.jsp");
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
    </body>
</html>