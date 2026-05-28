function [Slice_X, Slice_Y, Slice_Z, X, Y, Z] = slicecut(Data, Thresh)
% 
    Slice_X = cell.empty;
    Slice_Y = cell.empty;
    Slice_Z = cell.empty;
    tempX = cell.empty;
    tempY = cell.empty; 
    tempZ = cell.empty; 

    X = Data.Xclean;
    Y = Data.Yclean;
    Z = Data.Zclean;

%     j = 1;
% %     max_dist = abs(max(Z)-min(Z));
% %     Layers = find (Z<=(Z(idx_min)+Thresh));
%     for i = 2 : size(Z,2)
%         Layers{j}{i-1} = [X(i-1),Y(i-1),Z(i-1)];
% 
%         if (abs(Z(i-1) - Z(i))>Thresh)
%             j = j+1;           
%         end
%     end
%     Layers = cell2mat(Layers.');
%     Slice = find (Y<=(Y(idx_min)+0.1));
%     max_point_left = size(Z,2);
    k = 1;
    for i = 2 : size(X,2)
    
%         Slice_X{i-1} = X(1);
%         Slice_Y{i-1} = Y(1);
%         Slice_Z{i-1} = Z(1);
        tempX{i-1} = X(i-1);
        tempY{i-1} = Y(i-1);
        tempZ{i-1} = Z(i-1);

        if(abs(Z(i)-Z(i-1))>=Thresh)
            tempX = tempX(~cellfun('isempty', tempX));
            tempY = tempY(~cellfun('isempty', tempY));
            tempZ = tempZ(~cellfun('isempty', tempZ));
            Slice_X{k} = cell2mat(tempX);
            Slice_Y{k} = cell2mat(tempY);
            Slice_Z{k} = cell2mat(tempZ);
            k=k+1;
            tempX = cell.empty;    
            tempY = cell.empty; 
            tempZ = cell.empty; 
        end
        
%         max_point_left = max_point_left - size(Layer{i-1},2);
    end

    
end