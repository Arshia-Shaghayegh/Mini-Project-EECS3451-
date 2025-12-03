% part 2 – cleaning the noisy music signal using two different approaches
clear; clc; close all;

% loading the noisy music
[x, fs] = audioread('music_noisy.wav');
x = x(:,1);        % using one channel only
L = length(x);
t = (0:L-1)/fs;

% plotting the noisy signal
figure;
plot(t, x);
title('noisy music signal');
xlabel('time (s)');
ylabel('amplitude');
grid on;

% checking the frequency content to see the noise
xf = fft(x);
freq = (0:L-1) * (fs/L);
mag = abs(xf);

figure;
plot(freq(1:floor(L/2)), 20*log10(mag(1:floor(L/2))));
title('spectrum of the noisy audio');
xlabel('frequency (hz)');
ylabel('magnitude (db)');
grid on;

% finding the two largest unwanted tones manually
% (this is from observing the plot)
f_noise1 = 1125;   % first peak
f_noise2 = 2750;   % second peak



%% method 1 – using a simple time-domain smoothing filter

% making a moving average filter to soften quick fluctuations
m = 40;                             % window size for smoothing
h_smooth = ones(1,m) / m;           % moving-average kernel

% applying smoothing
y_smooth = filter(h_smooth, 1, x);

% plotting the smoothed signal
figure;
plot(t, y_smooth);
title('time-domain cleaned signal (smoothing)');
xlabel('time (s)');
ylabel('amplitude');
grid on;

% saving the first cleaned version
audiowrite('clean_method_time.wav', y_smooth, fs);


%% method 2 – removing tones using two notch filters

% converting target frequencies to normalized form
wn1 = f_noise1 / (fs/2);
wn2 = f_noise2 / (fs/2);

% making two separate notch filters with different bandwidths
bw = 0.02;              % notch width
[bn1, an1] = iirnotch(wn1, bw);
[bn2, an2] = iirnotch(wn2, bw);

% applying the filters one after the other
temp = filtfilt(bn1, an1, x);
y_notch = filtfilt(bn2, an2, temp);

% plotting the result of the notch filtering
figure;
plot(t, y_notch);
title('frequency-based cleaned signal (two notch filters)');
xlabel('time (s)');
ylabel('amplitude');
grid on;

% saving the second cleaned version
audiowrite('clean_method_notch.wav', y_notch, fs);

