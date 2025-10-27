function solution = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   solution - 方程组的解向量

    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if length(b) ~= m
        error('矩阵A的行数必须与向量b的长度相同');
    end
    
    % 检查矩阵是否为方阵
    if m ~= n
        warning('系数矩阵不是方阵，使用最小二乘法求解');
        solution = A \ b;  % 使用最小二乘法求解
    else
        % 检查矩阵是否奇异
        if rcond(A) < eps
            warning('系数矩阵接近奇异，解可能不准确');
            solution = A \ b;
        else
            % 使用左除法求解线性方程组
            solution = A \ b;
        end
    end
    
    % 验证解的正确性
    residual = norm(A * solution - b);
    fprintf('解的残差范数: %e\n', residual);
end

% 示例用法
% A = [2, 1, 1; 1, 3, 2; 1, 0, 0];
% b = [2; 5; 1];
% x = solve_linear_system(A, b);
% disp(x);