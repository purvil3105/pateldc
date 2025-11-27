f = 1
Fs = 1000
T = 3
n = 4
L = 2^n

N = T * Fs;               
t = linspace(0, T, N);     
x = sin(2 * %pi * f * t); 

x_min = min(x)
x_max = max(x)

step_size = (x_max-x_min)/L
Xq = floor(x/step_size +0.5) * step_size

subplot(2,1,1)
plot(t, x);
title("Original Wave");
xlabel("Time (s)");
ylabel("Amplitude");

subplot(2, 1, 2);
plot(t, Xq, 'r');
title("Quantized Wave");
xlabel("Time (s)");
ylabel("Amplitude");




