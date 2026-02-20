% test_fem.m — Unit tests for the 1D FEM heat conduction solver
%
% Run via: octave --no-gui test_fem.m
%
% Tests:
%   1. test_element_stiffness   — Ke = (k/h)*[1,-1;-1,1]
%   2. test_assembly_symmetry   — K is symmetric
%   3. test_analytical_agreement — FEM matches analytical at nodes
%   4. test_boundary_conditions  — boundary nodes match prescribed values

% Functions are in separate files (assemble_system.m, apply_boundary_conditions.m,
% solve_system.m, analytical_solution.m) and are found automatically by Octave
% when this script runs from the same directory.

n_tests = 0;
n_passed = 0;

% =========================================================================
% Test 1: Element stiffness matrix
% =========================================================================
n_tests = n_tests + 1;
test_name = 'test_element_stiffness';
try
    n_el = 1;
    L = 1.0;
    k = 50.0;
    Q = 0.0;  % source does not affect stiffness
    [K, ~] = assemble_system(n_el, L, k, Q);

    h = L / n_el;
    Ke_expected = (k / h) * [1, -1; -1, 1];

    err = norm(full(K) - Ke_expected, 'fro');
    if err < 1e-14
        fprintf('PASS: %s (error = %.2e)\n', test_name, err);
        n_passed = n_passed + 1;
    else
        fprintf('FAIL: %s (error = %.2e, expected < 1e-14)\n', test_name, err);
    end
catch e
    fprintf('FAIL: %s (exception: %s)\n', test_name, e.message);
end

% =========================================================================
% Test 2: Assembly symmetry
% =========================================================================
n_tests = n_tests + 1;
test_name = 'test_assembly_symmetry';
try
    n_el = 20;
    L = 1.0;
    k = 50.0;
    Q = 1000.0;
    [K, ~] = assemble_system(n_el, L, k, Q);

    sym_err = norm(full(K) - full(K)', 'fro');
    if sym_err < 1e-14
        fprintf('PASS: %s (symmetry error = %.2e)\n', test_name, sym_err);
        n_passed = n_passed + 1;
    else
        fprintf('FAIL: %s (symmetry error = %.2e, expected < 1e-14)\n', ...
                test_name, sym_err);
    end
catch e
    fprintf('FAIL: %s (exception: %s)\n', test_name, e.message);
end

% =========================================================================
% Test 3: Analytical agreement
% =========================================================================
n_tests = n_tests + 1;
test_name = 'test_analytical_agreement';
try
    n_el = 20;
    L = 1.0;
    k = 50.0;
    Q = 1000.0;
    T_left = 100.0;
    T_right = 200.0;

    n_nodes = n_el + 1;
    x = linspace(0, L, n_nodes)';

    [K, F] = assemble_system(n_el, L, k, Q);
    [K, F] = apply_boundary_conditions(K, F, T_left, T_right);
    T_fem = solve_system(K, F);
    T_exact = analytical_solution(x, Q, k, T_left, T_right, L);

    max_err = max(abs(T_fem - T_exact));
    if max_err < 1e-10
        fprintf('PASS: %s (max error = %.2e)\n', test_name, max_err);
        n_passed = n_passed + 1;
    else
        fprintf('FAIL: %s (max error = %.2e, expected < 1e-10)\n', ...
                test_name, max_err);
    end
catch e
    fprintf('FAIL: %s (exception: %s)\n', test_name, e.message);
end

% =========================================================================
% Test 4: Boundary conditions
% =========================================================================
n_tests = n_tests + 1;
test_name = 'test_boundary_conditions';
try
    n_el = 10;
    L = 2.0;
    k = 30.0;
    Q = 500.0;
    T_left = 50.0;
    T_right = 300.0;

    [K, F] = assemble_system(n_el, L, k, Q);
    [K, F] = apply_boundary_conditions(K, F, T_left, T_right);
    T_fem = solve_system(K, F);

    left_err = abs(T_fem(1) - T_left);
    right_err = abs(T_fem(end) - T_right);
    bc_err = max(left_err, right_err);

    if bc_err < 1e-14
        fprintf('PASS: %s (BC error = %.2e)\n', test_name, bc_err);
        n_passed = n_passed + 1;
    else
        fprintf('FAIL: %s (BC error = %.2e, expected < 1e-14)\n', ...
                test_name, bc_err);
    end
catch e
    fprintf('FAIL: %s (exception: %s)\n', test_name, e.message);
end

% =========================================================================
% Summary
% =========================================================================
fprintf('\n========================================\n');
fprintf('Results: %d / %d tests passed\n', n_passed, n_tests);
fprintf('========================================\n');

if n_passed < n_tests
    fprintf('SOME TESTS FAILED.\n');
    exit(1);
else
    fprintf('ALL TESTS PASSED.\n');
    exit(0);
end
