% 示例：使用 solve_linear_system 函数求解线性方程组
%
% 考虑以下线性方程组：
% 2x + y = 3
% x - y = 0
%
% 矩阵形式为 Ax = b，其中：
% A = [2, 1; 1, -1]
% b = [3; 0]

% 定义系数矩阵A和常数向量b
A = [2, 1; 1, -1];
b = [3; 0];

% 调用函数求解
x = solve_linear_system(A, b);

% 显示结果
fprintf('方程组的解为:\n');
fprintf('x = %.4f\n', x(1));
fprintf('y = %.4f\n', x(2));

% 验证解的正确性
verification = A * x;
fprintf('\n验证 A*x = b:\n');
fprintf('A*x = [%.4f; %.4f]\n', verification(1), verification(2));
fprintf('b   = [%.4f; %.4f]\n', b(1), b(2));

% 示例2：三元线性方程组
% x + 2y + 3z = 9
% 2x - y + z = 8
% 3x - z = 3
fprintf('\n\n示例2：三元线性方程组\n');
A2 = [1, 2, 3; 2, -1, 1; 3, 0, -1];
b2 = [9; 8; 3];
x2 = solve_linear_system(A2, b2);

fprintf('方程组的解为:\n');
fprintf('x = %.4f\n', x2(1));
fprintf('y = %.4f\n', x2(2));
fprintf('z = %.4f\n', x2(3));

% 验证解
verification2 = A2 * x2;
fprintf('\n验证 A*x = b:\n');
for i = 1:length(b2)
    fprintf('方程%d: A*x = %.4f, b = %.4f\n', i, verification2(i), b2(i));
end