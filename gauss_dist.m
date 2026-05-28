function f = gauss_dist(x, a, mu, s)
    p1 = -.5 * ((x - mu)/s) .^ 2;
%     p2 = (s * sqrt(2*pi));
    f = a.*exp(p1); 
end