% 示例：使用 solve_linear_system 函数求解线性方程组

% 示例 1: 二元线性方程组
% 2x + y = 3
% x - y = 0
A1 = [2 1; 1 -1];
b1 = [3; 0];
x1 = solve_linear_system(A1, b1);
fprintf('示例 1 - 方程组的解:\n');
fprintf('x = %.2f, y = %.2f\n\n', x1(1), x1(2));

% 示例 2: 三元线性方程组
% x + 2y + 3z = 9
% 2x - y + z = 8
% 3x - z = 3
A2 = [1 2 3; 2 -1 1; 3 0 -1];
b2 = [9; 8; 3];
x2 = solve_linear_system(A2, b2);
fprintf('示例 2 - 方程组的解:\n');
fprintf('x = %.2f, y = %.2f, z = %.2f\n\n', x2(1), x2(2), x2(3));

% 验证解的正确性
fprintf('验证示例 1 的解:\n');
result1 = A1 * x1;
fprintf('Ax = [%.2f; %.2f], b = [%.2f; %.2f]\n', result1(1), result1(2), b1(1), b1(2));
fprintf('误差: %.2e\n\n', norm(result1 - b1));

fprintf('验证示例 2 的解:\n');
result2 = A2 * x2;
fprintf('Ax = [%.2f; %.2f; %.2f], b = [%.2f; %.2f; %.2f]\n', ...
    result2(1), result2(2), result2(3), b2(1), b2(2), b2(3));
fprintf('误差: %.2e\n', norm(result2 - b2));