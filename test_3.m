False_pos = [];
Percentage_GT = [];

if(~synth)
    for i = 1 : length(pair_cells)
        T1 = (length(pair_cells{i}))/length(result_final);
        T0 = length(pair_cells_0{i})/length(result_final);

        
        for j = 1 : length(GT)
            NGT = length(GT{j}(2:end,:));
            T1 = (sum(all(ismember(pair_cells{i}(:,[6,7]),GT{j}(2:end,[1,2]),'rows') == 1,2)));
            if(all(pair_cells{i}(1,[4,5]) == GT_name(j,:)))               
                % T1 = length(result_final)/length(pair_cells{i});
                % Percentage_GT = [Percentage_GT;pair_cells{i}(1,4),pair_cells{i}(1,5),NGT/T1,NGT/T0,100-((NGT/T1)/(NGT/T0)*100)];
                Percentage_GT = [Percentage_GT;pair_cells{i}(1,4),pair_cells{i}(1,5),(T1/NGT)*100];
            else
                False_pos(i,:) = [pair_cells{i}(1,4),pair_cells{i}(1,5),(length(pair_cells{i}(:,6))/length(result_final))*100];
            end
                % Percentage_GT(j,:) = [pair_cells{i}(1,4),pair_cells{i}(1,5),((sum(all(ismember(pair_cells{i}(:,[6,7]),GT{j}(2:end,:)) == [1,1],2))) / length(GT{j}(2:end,:))) * 100];
                % Percentage_GT(j,:) = [pair_cells{i}(1,4),pair_cells{i}(1,5),100-(length(GT{j}(2:end,:)) / ((sum(all(ismember(pair_cells{i}(:,[6,7]),GT{j}(2:end,:)) == [1,1],2))) * 100))];
            if(all(pair_cells{i}(1,[4,5]) == [GT_name(j,2),GT_name(j,1)]))
                 % Percentage_GT(j+1,:) =[pair_cells{i}(1,4),pair_cells{i}(1,5),((sum(all(ismember(pair_cells{i}(:,[6,7]),GT{j}(2,end,:)) == [1,1],2))) / length(GT{j}(2,end,:))) * 100]; %INVERSE
                Percentage_GT = [Percentage_GT;pair_cells{i}(1,4),pair_cells{i}(1,5),(T1/NGT)*100];
                 % Percentage_GT(j+1,:) = [pair_cells{i}(1,4),pair_cells{i}(1,5),100-(((sum(all(ismember(pair_cells{i}(:,[6,7]),GT_flip) == [1,1],2)))) / length(result_final) * 100)];
            else
                False_pos(i,:) = [pair_cells{i}(1,4),pair_cells{i}(1,5),(length(pair_cells{i}(:,6))/length(result_final))*100];
            end
        end
    end
end

coherence = zeros(length(pair_cells)-2,1);
for p = 1 : length(pair_cells)
    coherence(p,:) = mean(diff(pair_cells{p}(:,6)-pair_cells{p}(:,7)));
    if(~isnan(coherence(p)) & length(diff(pair_cells{p}(:,6)-pair_cells{p}(:,7))) > 2)
        if(coherence(p) ~= 0)           
            % % coherence(p,:) = 100-(mean((abs(diff(pair_cells{p}(:,6)-pair_cells{p}(:,7))))/(max(abs(diff(pair_cells{p}(:,6)-pair_cells{p}(:,7))))))*100);
            assemb = abs(diff(pair_cells{p}(:,6)-pair_cells{p}(:,7)));
            feat = [];
            extract_feat = [];
            % for i = 1 : length(assemb)
            % 
            %     if(assemb(i) == 1)
            %         feat = [feat,i];
            %     else
            %         extract_feat = [extract_feat,[{feat};length(feat)]];
            %         feat = [];
            %     end                 
            % 
            % end
            % mu = mean(assemb); % Moyenne des valeurs
            % sigma = std(assemb); % Écart-type des valeurs
            % epsilon = 1e-6; % Petite valeur pour éviter la division par 0
            % 
            % coherence(p,:) = max(0, 100 * (1 - (sigma / (mu + epsilon))));

            mu = mean(assemb); % Moyenne des valeurs
            mad_value = mean(abs(assemb - mu)); % Écart absolu moyen
            epsilon = 1e-6; % Petite valeur pour éviter la division par 0

            coherence(p) = 100-(abs(100 * (1 - (mad_value / (mu + epsilon)))));
            % coherence(p) = max(0, 100 * (1 - (mad_value / (mu + epsilon))));
        else
            coherence(p) = 100;
        end
    else
        coherence(p,:) = 0;
    end
end