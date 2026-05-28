function test = isequalRel(x,y,tol)
test = ( abs(x+y) <= ( tol*max(abs(x),abs(y)) + eps) );
% if (!test)
%     printf("fail x=%e y=%e tol=%e\n", x, y, tol);
end