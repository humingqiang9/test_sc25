function [x, flag] = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 解向量
%   flag - 求解状态 (1=成功, 0=无解, -1=无穷解)

% 检查输入矩阵的维度
[m, n] = size(A);
if length(b) ~= m
    error('矩阵A的行数必须与向量b的长度相同');
end

% 计算增广矩阵的秩
Ab = [A, b];
rank_A = rank(A);
rank_Ab = rank(Ab);

% 判断解的情况
if rank_A ~= rank_Ab
    % 无解情况
    x = [];
    flag = 0;
    fprintf('线性方程组无解\n');
elseif rank_A == n
    % 唯一解情况
    x = A \ b;
    flag = 1;
    fprintf('线性方程组有唯一解\n');
else
    % 无穷解情况
    x = A \ b;  % 返回一个特解
    flag = -1;
    fprintf('线性方程组有无穷多解\n');
end

% 显示解
if flag == 1
    fprintf('解为:\n');
    for i = 1:length(x)
        fprintf('x(%d) = %.4f\n', i, x(i));
    end
end

end