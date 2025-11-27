clc;
clear;
close;

No_symbol = 1000;          // Number of QPSK symbols
SNR_dB = 20;               // Signal to Noise Ratio in dB

SNR_linear = 10^(SNR_dB/10);
N0 = 1 / SNR_linear;       // Noise power

bits = grand(1, 2*No_symbol, "uin", 0, 1);   // 0/1 random bits

I = zeros(1, No_symbol);   // In-phase component
Q = zeros(1, No_symbol);   // Quadrature component

for k = 1:No_symbol

    b1 = bits(2*k - 1);
    b2 = bits(2*k);

    // Gray mapping
    if (b1==0 & b2==0) then
        I(k) = +1; Q(k) = +1;
    elseif (b1==0 & b2==1) then
        I(k) = -1; Q(k) = +1;
    elseif (b1==1 & b2==1) then
        I(k) = -1; Q(k) = -1;
    elseif (b1==1 & b2==0) then
        I(k) = +1; Q(k) = -1;
    end
end

const = I + %i * Q;

noise = sqrt(N0/2) * (rand(1, No_symbol, "normal") + %i*rand(1, No_symbol, "normal"));
rx = const + noise;

clf();

subplot(1,2,1);
plot(real(const), imag(const), 'bo');
set(gca(), "data_bounds", [-2 -2; 2 2]);
title("QPSK Constellation (No Noise)");
xlabel("In-phase (I)");
ylabel("Quadrature (Q)");
xgrid();

subplot(1,2,2);
plot(real(rx), imag(rx), 'r.');
set(gca(), "data_bounds", [-2 -2; 2 2]);
title("QPSK Constellation (With Noise - " + string(SNR_dB) + " dB)");
xlabel("In-phase (I)");
ylabel("Quadrature (Q)");
xgrid();
