function T = solve_system(K, F)
    % Solve the linear system K * T = F using direct backslash solver.
    T = K \ F;
end
