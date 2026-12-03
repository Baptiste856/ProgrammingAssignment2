makeCacheMatrix <- function(x = matrix()) {
  m <- x
  v <- NULL
  setm <- function(p){
    m <- p
    v <- NULL
  }
  getm <- function() m
  geti <- function() v
  seti <- function(a){
    v <- a
  }
  list(setm = setm, getm = getm, geti = geti, seti = seti)
}


## Write a short comment describing this function

cacheSolve <- function(x, ...) {
  t <- x$geti()
  print(t)
  if(is.null(t)){
    l <- x$getm()
    v <- solve(l)
    x$seti(v)
    v
    
  }
  else{
    v <- x$geti()
    v
  }
  l
  ## Return a matrix that is the inverse of 'x'
}