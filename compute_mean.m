function avg = compute_mean(data)
% COMPUTE_MEAN Вычисляет среднее значение массива данных
% Вход:
%   data - вектор или матрица числовых значений
% Выход:
%   avg - среднее значение элементов

    if isempty(data)
        avg = NaN; % Возвращаем NaN для пустого массива
    else
        avg = sum(data(:)) / numel(data); % Вычисляем среднее значение
    end
end