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
        <h1>Home Page</h1>
        <form method="POST">
            <input type="number"
            name = "rno"
            placeholder="Enter Roll Number"
            required
            min = 1
            />
            <br/>
            <br/>
            <input type="text"
            name = "name"
            placeholder="Enter Name"
            required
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
            />
            <br/>
            <br/>
            <input type="submit"
            name = "btn"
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
                    String sql = "insert into student(rno,name,marks)values(?,?,?)";

                    PreparedStatement pst = con.prepareStatement(sql);
                    pst.setInt(1,rno);
                    pst.setString(2,name);
                    pst.setInt(3,marks);
                    pst.executeUpdate();
                    out.println("saved");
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