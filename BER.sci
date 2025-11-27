clc;
clear;
close;

// ================= PARAMETERS =================
Nbits = 100000;              // Number of bits
EbN0_dB = 0:1:12;            // Eb/N0 range in dB

BER_sim = zeros(1, length(EbN0_dB));
BER_theory = zeros(1, length(EbN0_dB));

// ================= BIT GENERATION =================
bits = grand(1, Nbits, "uin", 0, 1);   // Random 0/1 bits

// BPSK mapping: 0 → -1, 1 → +1
symbols = 2*bits - 1;

// ================= MAIN LOOP =================
for k = 1:length(EbN0_dB)

    // Convert Eb/N0 from dB to linear
    EbN0 = 10^(EbN0_dB(k)/10);

    // Noise spectral density
    N0 = 1 / EbN0;

    // AWGN noise
    noise = sqrt(N0/2) * rand(1, Nbits, "normal");

    // Received signal
    rx = symbols + noise;

    // Detection (Threshold at 0)
    bits_hat = rx > 0;

    // Simulated BER
    BER_sim(k) = sum(bits_hat <> bits) / Nbits;

    // Theoretical BER for BPSK
    BER_theory(k) = 0.5 * erfc(sqrt(EbN0));

end

// ================= PLOTTING =================
figure();
semilogy(EbN0_dB, BER_sim, 'ro-');
semilogy(EbN0_dB, BER_theory, 'b*-');

xlabel("Eb/N0 (dB)");
ylabel("Bit Error Rate (BER)");
title("BER vs Eb/N0 for BPSK over AWGN Channel");
legend("Simulated BER", "Theoretical BER");
xgrid();
