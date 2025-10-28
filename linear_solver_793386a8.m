function solution = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   solution - 方程组的解向量

    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if m ~= length(b)
        error('系数矩阵A的行数必须与常数向量b的长度相同');
    end
    
    % 检查矩阵是否为方阵（对于唯一解的情况）
    if m == n
        % 检查矩阵是否奇异
        if rcond(A) < eps
            warning('系数矩阵接近奇异，解可能不准确');
            solution = A \ b;
        else
            solution = A \ b;
        end
    elseif m > n
        % 超定系统，使用最小二乘解
        solution = A \ b;
        fprintf('系统为超定方程组，返回最小二乘解\n');
    else
        % 欠定系统，返回最小范数解
        solution = A \ b;
        fprintf('系统为欠定方程组，返回最小范数解\n');
    end
end

% 示例用法
function demo()
    % 示例1: 三元线性方程组
    % 2x + 3y + z = 1
    % x - y + 2z = 4
    % 3x + y - z = 2
    A1 = [2, 3, 1;
          1, -1, 2;
          3, 1, -1];
    b1 = [1; 4; 2];
    
    fprintf('示例1 - 三元线性方程组:\n');
    disp('系数矩阵 A:');
    disp(A1);
    disp('常数向量 b:');
    disp(b1);
    
    x1 = solve_linear_system(A1, b1);
    fprintf('解向量 x:\n');
    disp(x1);
    
    % 验证解
    fprintf('验证: Ax - b =\n');
    disp(A1 * x1 - b1);
    
    % 示例2: 超定方程组
    fprintf('\n示例2 - 超定方程组:\n');
    A2 = [1, 1;
          1, 2;
          1, 3;
          1, 4];
    b2 = [2; 3; 5; 7];
    
    x2 = solve_linear_system(A2, b2);
    fprintf('最小二乘解 x:\n');
    disp(x2);
end