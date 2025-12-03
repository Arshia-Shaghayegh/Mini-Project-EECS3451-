% part 1 – fir bandpass filter design using the parks–mcclellan method

clear; clc; close all;

% setting the sampling frequency
fs = 8000;

% writing the band edges in hz (stopband–passband–stopband)
f = [500 1500 2000 3000];

% giving the desired amplitudes in each band (0 for stop, 1 for pass)
a = [0 1 0];

% giving the ripple limits for each band
dev = [0.01 0.01 0.001];

% estimating the filter order and getting the normalized bands
[n, fo, ao, w] = firpmord(f, a, dev, fs);

fprintf("estimated filter order n = %d\n", n);
fprintf("filter length = %d taps\n", n+1);

% designing the fir filter using the estimated order
h = firpm(n, fo, ao, w);

% plotting the magnitude and phase of the filter
figure;
freqz(h, 1, 2048, fs);
title("bandpass fir filter – magnitude and phase");

% plotting only the magnitude for a clearer check
[H, freq] = freqz(h, 1, 4096, fs);

figure;
plot(freq, abs(H), 'linewidth', 1.4, 'color', [0.1 0.4 0.8]);
grid on;
title("filter magnitude response check");
xlabel("frequency (hz)");
ylabel("|H(f)|");

% printing the first 20 coefficients (whole filter is length n+1)
disp("first 20 filter coefficients:");
disp(h(1:20));
