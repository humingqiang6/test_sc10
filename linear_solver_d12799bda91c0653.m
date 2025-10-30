function x = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 方程组的解向量
%
% 示例:
%   A = [2, 1; 1, -1];
%   b = [3; 0];
%   x = solve_linear_system(A, b);
%   结果: x = [1; 1]

    % 检查输入参数
    if nargin ~= 2
        error('需要两个输入参数: A (系数矩阵) 和 b (常数向量)');
    end
    
    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if length(b) ~= m
        error('矩阵A的行数必须等于向量b的长度');
    end
    
    % 检查矩阵是否为奇异矩阵
    if rank(A) < min(m, n)
        warning('系数矩阵A可能为奇异矩阵或欠定系统');
    end
    
    % 求解线性方程组 Ax = b
    % 使用左除运算符 (\) 这是MATLAB中求解线性方程组的标准方法
    x = A \ b;
    
    % 验证解的正确性
    residual = norm(A * x - b);
    if residual > 1e-10
        warning('解的残差较大，可能不准确。残差 = %f', residual);
    end
    
end