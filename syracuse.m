clear
close all

lambda = 100;
base  = 10e-15;

for i = 1 : lambda

    if mod(base,2) == 0
        base = base / 2;
    elseif mod(base,2) ~= 0
        base = 3*base + 1;
    end
    syr(i) = base;
end

figure(1)
plot(syr)