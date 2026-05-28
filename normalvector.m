function[normal,tangeante] = normalvector(pts)
    data = [pts(:,1), pts(:,2)];
    data = data - repmat(mean(data,1),size(data,1),1);
    A = cov(data);
    [V, LAMBDA] = eig(A);
    [~,idx] = min(diag(LAMBDA));
    normal = V(:,idx)./norm(V(:,idx));
    [~,idx] = max(diag(LAMBDA));
    tangeante = V(:,idx)./norm(V(:,idx));
end