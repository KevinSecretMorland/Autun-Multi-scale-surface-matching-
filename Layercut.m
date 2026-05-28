function [Ring_X, Ring_Y, Ring_Z, X, Y, Z, idx_min, Ring] = Layercut(Data, Thresh)

    % X = Data.Xclean;
    % Y = Data.Yclean;
    % Z = Data.Zclean;
    
    X = Data.Location(:,1)';
    Y = Data.Location(:,2)';
    Z = Data.Location(:,3)';
    Z = Z+abs(min(Z));

    Ring_X = cell.empty;
    Ring_Y = cell.empty;
    Ring_Z = cell.empty;

    sort_Z = sort(Z);
    %adresse minimum
    [~,idx_min] = min(Z);
    %minimum = Z(idx_min);
    %add_mini = find(sort_Z==minimum);
    
    %chercher toutes les valeurs d'index correspondantes à l'index de la valeur minimale trouvée.
    %avec un threshold inf et sup (peut être +-0.1 ou 0.05)
    Ring = find (Z<=(Z(idx_min)+Thresh));
    max_point_left = size(Z,2);
    i=1;
    
      while(max_point_left >= 0 && size(Ring,2) >= 3)

        %Transformer valeur d'index en position réelle
        Ring_Z{i}=Z(Ring);
        Ring_X{i}=X(Ring);
        Ring_Y{i}=Y(Ring);
      
        %Récupérer la valeur maximum de Ring_Z et chercher son adresse supérieur
    
        maximum = max(Ring_Z{i});
        add_maxi = find(sort_Z==maximum,1,"first");
        
%         valeur sup
        if (add_maxi ~= size(Z,2))
            greater_Ring_Z = sort_Z(add_maxi+1);
        else
            greater_Ring_Z = sort_Z(add_maxi);
        end
       
        %chercher adresse valeur sup
        idx_greater = find(Z==greater_Ring_Z,1, 'first');
        
        Ring = find (Z>=(Z(idx_greater)) & Z<=(Z(idx_greater)+Thresh));
        max_point_left = max_point_left - size(Ring,2);
        i = i+1;
    
      end


end