<!doctype html>
<html lang="en">
  <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="css/style.css" rel="stylesheet"/>
    <title>Add Notes</title>
    <%@include file="all_js_css.jsp"%>
  </head>
  <body>
  	<div class="container">
  		<%@include file="navbar.jsp"%>
  		<br>
  		<h1>Please fill your note details</h1>
  		<!-- This is form -->
  		<form action="SaveNoteServlet" method="post">
	  		<div class="mb-3">
	    			<label for="title" class="form-label">Note title</label>
	    			<input 
	    			name="title"
	    			type="text" 
	    			required 
	    			class="form-control" 
	    			id="title" 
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
	    				></textarea>
	  	   </div>
	  	   <div class="container text-center">
	  	   		<button type="submit" class="btn btn-primary">Add</button>
	  	   </div>
	  	    
	  	  
	  </form>
  		
  		
  	
  	</div>
  </body>
</html>