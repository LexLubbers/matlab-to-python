function [K, F] = apply_boundary_conditions(K, F, T_left, T_right)
    % Apply Dirichlet boundary conditions using direct elimination.
    %
    % For each prescribed DOF i with value T_i:
    %   1. Subtract column K(:,i)*T_i from F (transfer known contribution)
    %   2. Zero out row i and column i of K
    %   3. Set K(i,i) = 1 and F(i) = T_i

    n = size(K, 1);

    % --- Left boundary: node 1, T = T_left ---
    F = F - K(:, 1) * T_left;
    K(1, :) = 0;
    K(:, 1) = 0;
    K(1, 1) = 1;
    F(1) = T_left;

    % --- Right boundary: node n, T = T_right ---
    F = F - K(:, n) * T_right;
    K(n, :) = 0;
    K(:, n) = 0;
    K(n, n) = 1;
    F(n) = T_right;
end
