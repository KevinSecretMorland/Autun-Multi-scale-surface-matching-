function [synth] = create_synth(xmin, xmax, ymin, ymax,nb_points, K)
    %c_type is always 1 or -1
%     c_type = c_type/abs(c_type);
    % xmin = 0;
    % xmax = 100;
    
    para = double.empty;
    synth = double.empty;
    k1 = 1;
    k2 = 0;
%     t = meshgrid(linspace(xmin,xmax,nb_points));
    % b = 10*pi;
    % a = 2;
%     K = gauss_dist(t,a,b,pi/4);
    [X,Y] = meshgrid(linspace(xmin,xmax,nb_points));

    toto = (cos(k1*X).*cos(k2*Y));
    Z = toto +K;
    [~,Y] = meshgrid(linspace(0,1,nb_points));
    for i = 1 : 30
        synth = [synth;X(1,:)',Z(1,:)',Y(i,:)'];

        para = [para;xmax min(toto(1,:)) Y(i,1)'];

        iter = ymax/abs(ymax);
        for j = min(toto(1,:)) : iter : ymax
            
            para = [para; xmax, ymin+j, Y(uint8(abs(i)),1)'];
        end
        para = [para;xmax ymax Y(uint8(abs(i)),1)'];
        for j = 1 : 1 : xmax
            para = [para; xmax-j ymax Y(uint8(abs(i)),1)'];
        end
        para = [para; xmin ymax Y(uint8(abs(i)),1)'];
        for j = ymax : -iter : ymin
            para = [para; xmin, ymax-j+min(toto(1,:)), Y(uint8(abs(i)),1)'];
        end
    
        synth = [synth;para];
    end
    

end