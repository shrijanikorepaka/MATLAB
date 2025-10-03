clc; clear;
x = -3:0.02:3;       
y = 6.5 * sin((2.1*x) + (pi/3)); 
fractions = [0.3, 0.6];  
for f_index = 1:length(fractions)
    f = fractions(f_index); 
    z = y;  
    N = length(y);
    num_corrupt = round(f * N);
    corrupt_idx = randperm(N, num_corrupt);
    z(corrupt_idx) = z(corrupt_idx) + (100 + 20 * rand(1, num_corrupt));
    ymedian = zeros(1, N);
    for i = 1:N
        left = max(1, i - 8);
        right = min(N, i + 8);
        neighborhood = z(left:right);
        ymedian(i) = median(neighborhood);
    end
    ymean = zeros(1, N);
    for i=1:N
        left = max(1, i - 8);
        right = min(N, i + 8);
        neighborhood = z(left:right);
        ymean(i) = mean(neighborhood);
    end
    yquartile = zeros(1, N);
    for i=1:N
        left = max(1, i - 8);
        right = min(N, i + 8);
        neighborhood = z(left:right);
        yquartile(i) = prctile(neighborhood, 25);
    end
    figure;
    plot(x, y, 'w', 'LineWidth', 1.5); hold on;
    plot(x, z, 'r', 'LineWidth', 1);
    plot(x, ymedian, 'b', 'LineWidth', 1.2);
    plot(x, ymean, 'g', 'LineWidth', 1.2);
    plot(x, yquartile, 'm', 'LineWidth', 1.2);
    legend('Original', 'Corrupted', 'Median Filter', 'Mean Filter', 'Quartile Filter');
    title(sprintf('Signal Filtering (f = %.0f%% corruption)', f*100));
    xlabel('x'); ylabel('Amplitude');
    grid on;
    rmse_median = sum((y - ymedian).^2) / sum(y.^2);
    rmse_mean   = sum((y - ymean).^2) / sum(y.^2);
    rmse_quart  = sum((y - yquartile).^2) / sum(y.^2);
    fprintf('\n=== Results for f = %.0f%% corruption ===\n', f*100);
    fprintf('RMSE (Median Filter)   = %.6f\n', rmse_median);
    fprintf('RMSE (Mean Filter)     = %.6f\n', rmse_mean);
    fprintf('RMSE (Quartile Filter) = %.6f\n', rmse_quart);
end
