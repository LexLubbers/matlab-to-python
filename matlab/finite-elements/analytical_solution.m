function T = analytical_solution(x, Q, k, T_left, T_right, L)
    % Analytical solution for 1D steady-state heat conduction with
    % constant source Q, constant conductivity k, and Dirichlet BCs.
    %
    % From -k * d2T/dx2 = Q:
    %   T(x) = -Q/(2k) * x^2 + C1*x + C2
    %
    % BCs: T(0) = T_left  =>  C2 = T_left
    %       T(L) = T_right =>  C1 = (T_right - T_left)/L + Q*L/(2*k)

    C2 = T_left;
    C1 = (T_right - T_left) / L + Q * L / (2 * k);
    T = -Q / (2 * k) * x.^2 + C1 * x + C2;
end
