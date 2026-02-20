% main.m — 1D Steady-State Heat Conduction FEM Solver
%
% Solves: -d/dx(k * dT/dx) = Q(x) on [0, L]
% with Dirichlet BCs: T(0) = T_left, T(L) = T_right
%
% Uses linear (2-node) finite elements with sparse triplet assembly.
% Functions are in separate files: assemble_system.m, apply_boundary_conditions.m,
% solve_system.m, analytical_solution.m.

% --- Problem parameters ---
L       = 1.0;       % Length of rod [m]
k       = 50.0;      % Thermal conductivity [W/(m*K)]
Q       = 1000.0;    % Volumetric heat source [W/m^3]
T_left  = 100.0;     % Left BC [deg C]
T_right = 200.0;     % Right BC [deg C]
n_elements = 20;     % Number of finite elements

% --- Mesh ---
n_nodes = n_elements + 1;
x = linspace(0, L, n_nodes)';

% --- Assemble global system ---
[K, F] = assemble_system(n_elements, L, k, Q);

fprintf('Global stiffness matrix: %d x %d, %d nonzeros\n', ...
        size(K, 1), size(K, 2), nnz(K));

% --- Apply Dirichlet BCs ---
[K, F] = apply_boundary_conditions(K, F, T_left, T_right);

% --- Solve ---
T_fem = solve_system(K, F);

% --- Analytical solution ---
T_exact = analytical_solution(x, Q, k, T_left, T_right, L);

% --- Compute error ---
max_error = max(abs(T_fem - T_exact));
fprintf('\n--- Results ---\n');
fprintf('Number of elements: %d\n', n_elements);
fprintf('Number of nodes:    %d\n', n_nodes);
fprintf('Max nodal error:    %.2e\n', max_error);

% For linear elements with constant source and conductivity, FEM is exact
% at nodes (the polynomial order matches). Error should be ~1e-14.
if max_error < 1e-10
    fprintf('FEM matches analytical solution to machine precision.\n');
else
    fprintf('WARNING: Error larger than expected (%.2e).\n', max_error);
end

% Print nodal values
fprintf('\n  Node    x [m]     T_FEM [C]   T_exact [C]   Error\n');
fprintf('  ----   ------    ---------   -----------   ---------\n');
for i = 1:n_nodes
    fprintf('  %4d   %6.4f    %9.4f    %9.4f    %9.2e\n', ...
            i, x(i), T_fem(i), T_exact(i), abs(T_fem(i) - T_exact(i)));
end

% --- Plot ---
x_fine = linspace(0, L, 200)';
T_fine = analytical_solution(x_fine, Q, k, T_left, T_right, L);

figure('visible', 'off');
plot(x_fine, T_fine, 'b-', 'LineWidth', 1.5); hold on;
plot(x, T_fem, 'ro', 'MarkerSize', 6, 'MarkerFaceColor', 'r');
xlabel('Position x [m]');
ylabel('Temperature T [deg C]');
title('1D Steady-State Heat Conduction — FEM vs Analytical');
legend('Analytical', 'FEM (linear elements)', 'Location', 'NorthWest');
grid on;
hold off;

print('-dpng', '-r150', 'fem_result.png');
fprintf('\nPlot saved to fem_result.png\n');
