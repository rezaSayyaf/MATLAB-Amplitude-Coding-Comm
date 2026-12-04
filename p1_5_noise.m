
noise = randn(1, 3000);

figure;
histogram(noise, 50, 'Normalization', 'pdf');
hold on;

x = -4:0.1:4;
y = (1/sqrt(2*pi)) * exp(-x.^2 / 2);
plot(x, y, 'r', 'LineWidth', 2);

legend('Empirical (Noise)', 'Theoretical Gaussian');
grid on;

m = mean(noise);
fprintf('Mean of the noise: %.4f\n', m);

v = var(noise);
fprintf('Variance of the noise: %.4f\n', v);
