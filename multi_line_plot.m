% MATLAB script to create a plot with multiple lines and save it with a random filename

% Generate sample data for multiple lines
x = 0:0.1:10;
y1 = sin(x);
y2 = cos(x);
y3 = sin(x) .* cos(x);
y4 = sin(x).^2;

% Create the plot with multiple lines
figure;
plot(x, y1, 'r-', 'LineWidth', 2, 'DisplayName', 'sin(x)');
hold on;
plot(x, y2, 'b--', 'LineWidth', 2, 'DisplayName', 'cos(x)');
plot(x, y3, 'g:', 'LineWidth', 2, 'DisplayName', 'sin(x)*cos(x)');
plot(x, y4, 'm-.', 'LineWidth', 2, 'DisplayName', 'sin²(x)');
hold off;

% Add title, labels, and legend
title('Multiple Line Plot');
xlabel('x');
ylabel('y');
legend show;
grid on;

% Generate a random filename for saving the plot
random_name = ['plot_' num2str(randi(9999)) '.png'];

% Save the plot with the random filename
saveas(gcf, random_name);

fprintf('Plot saved as %s\n', random_name);