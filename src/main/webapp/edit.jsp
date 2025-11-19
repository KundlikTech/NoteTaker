<%@page import="com.helper.*,org.hibernate.*,com.entities.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit your note</title>
<%@include file="all_js_css.jsp" %>
</head>
<body>
<div class="container">
		<%@include file="navbar.jsp"%>
		<br>
  		<h1>This is edit page</h1>
  		<%
  		int noteId=Integer.parseInt(request.getParameter("note_id").trim());
  		Session s=FactoryProvider.getFactory().openSession();
		Note note=(Note)s.get(Note.class,noteId);
  		%>
  		<form action="UpdateServlet" method="post">
  			<input value="<%=note.getId() %>" name="noteId" type="hidden"/>
	  		<div class="mb-3">
	    			<label for="title" class="form-label">Note title</label>
	    			<input 
	    			name="title"
	    			type="text" 
	    			required 
	    			class="form-control" 
	    			id="title" 
	    			placeholder="Enter here"
	    			value="<%=note.getTitle() %>"
	    			aria-describedby="emailHelp">
	  	    </div>
	  		<div class="mb-3">
	    			<label for="content" class="form-label">Note Content</label>
	    			<textarea 
	    			name="content"
	    			id="content" 
	    			placeholder="enter your content here" 
	    			class="form-control"
	   				style="height:300px"
	   				required
	    			><%=note.getContent()%></textarea>
	  	   </div>
	  	   <div class="container text-center">
	  	   		<button type="submit" class="btn btn-success">Save your note</button>
	  	   </div>
	  	    
	  	  
	  </form>
	</div>
</body>
</html>