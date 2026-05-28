out_diag = {};
for i = 1 : max(vec(:,1))
    percent = [];
    for j = 1 : max(vec(:,1))
        if (size(vec(vec(:,1) == i,2),1) > 1 && size(vec(vec(:,1) == j,2),1) > 1)
            test_diag = (diag(pdist2(vec(vec(:,1) == i,2),vec(vec(:,1) == j,2))));
        elseif (isempty(vec(vec(:,1) == i,2)) || isempty(vec(vec(:,1) == j,2)))
            test_diag = 6;
        else
            test_diag = (pdist2(vec(vec(:,1) == i,2),vec(vec(:,1) == j,2)));
        end
        percent = [percent;(sum(test_diag <= 1) / length(test_diag))*100];
        if(i ~= j && percent(end) <= 20)
            out_diag = [out_diag;{i,j},{percent}];
            percent = [];
        end
    end
end
figure
stem(out_diag(:,1),out_diag(:,3),'filled')
