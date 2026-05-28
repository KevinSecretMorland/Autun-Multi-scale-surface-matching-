function[var_angle_norm] = var_norm(patch)
    angle_norm = double.empty;
    for i = 1 : length(patch)-1
        
%             angle_norm = [angle_norm, atan2(patch(:,i),patch(:,i+1))]
            angle_norm = [angle_norm, (atan2(patch(1,i)*patch(2,i+1)-patch(1,i+1)*patch(2,i),patch(1,i)*patch(1,i+1)+patch(2,i)*patch(2,i+1)))];
%             angle_norm = [angle_norm, real(acosd(max(min(dot(patch(:,i),patch(:,i+1))/(norm(patch(:,i))*norm(patch(:,i+1))),1),-1)))]
%             angle_norm = [angle_norm, subspace(patch(:,i+1), patch(:,i))*180/pi]

    end
%     sumsin = sum(sin(angle_norm));
%     sumcos = sum(cos(angle_norm));
%     mean_angle = atan2(sumsin,sumcos);
% 
%     sumsin = sum(sin((angle_norm(:)-mean_angle).^2));
%     sumcos = sum(cos((angle_norm(:)-mean_angle).^2));
% 
%     var_angle_norm = atan2(sumsin,sumcos);
%     var_angle_norm = var(sin(angle_norm)) + var(cos(angle_norm));
    var_angle_norm = std(angle_norm);
end