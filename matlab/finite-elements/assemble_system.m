function [K, F] = assemble_system(n_elements, L, k, Q)
    % Assemble global stiffness matrix K (sparse) and load vector F.
    %
    % Uses linear 2-node elements with constant k and Q.
    % Element stiffness: Ke = (k/h) * [1, -1; -1, 1]
    % Element load:      Fe = (Q*h/2) * [1; 1]
    %
    % Sparse triplet assembly: accumulate (row, col, val) entries, then
    % build the sparse matrix in one call via sparse(row, col, val, m, n).

    n_nodes = n_elements + 1;
    h = L / n_elements;

    % Element stiffness and load (same for every element since k, Q, h constant)
    Ke = (k / h) * [1, -1; -1, 1];
    Fe = (Q * h / 2) * [1; 1];

    % Pre-allocate triplet arrays: each element contributes 2x2 = 4 entries
    n_entries = 4 * n_elements;
    row = zeros(n_entries, 1);
    col = zeros(n_entries, 1);
    val = zeros(n_entries, 1);

    F = zeros(n_nodes, 1);

    idx = 0;
    for e = 1:n_elements
        % Global node indices for element e
        nodes = [e, e + 1];

        % Scatter element stiffness into triplet arrays
        for i = 1:2
            for j = 1:2
                idx = idx + 1;
                row(idx) = nodes(i);
                col(idx) = nodes(j);
                val(idx) = Ke(i, j);
            end
        end

        % Scatter element load into global load vector
        F(nodes) = F(nodes) + Fe;
    end

    % Build sparse global stiffness matrix from triplets
    K = sparse(row, col, val, n_nodes, n_nodes);
end
