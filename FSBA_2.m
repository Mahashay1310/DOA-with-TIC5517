% Frequency Sub-band Analysis in MATLAB
close all;
clear all; 
clc;

% Parameters
fs = 44100; % Sampling frequency (Hz)
duration = 3; % Duration of the signal (seconds)

% Create time vector
% t = 0:1/fs:duration;
t = 0:1/fs:0.04;
% Generate a test signal (sine wave)
frequency = 500; % Frequency of the sine wave (Hz)
testSignal = sin(2 * pi * frequency * t);

% Number of sub-bands
numSubBands = 5;

% Create a filter bank with bandpass filters
filterBank = zeros(numSubBands, length(t));

% Filter parameters for each sub-band
centerFrequencies = [100, 200, 300, 400, 500]; % Center frequencies of sub-bands (Hz)
bandwidths = [50, 50, 50, 50, 50]; % Bandwidths of sub-bands (Hz)

% Generate the filter bank
for i = 1:numSubBands
    filterBank(i, :) = bandpass(testSignal, [centerFrequencies(i) - bandwidths(i)/2, centerFrequencies(i) + bandwidths(i)/2], fs);
end

% Plot the original signal and sub-band signals
figure;

subplot(2, 1, 1);
plot(t, testSignal);
xlabel('Time (s)');
ylabel('Amplitude');
title('Original Signal');
grid on;

subplot(2, 1, 2);
plot(t, filterBank');
xlabel('Time (s)');
ylabel('Amplitude');
title('Sub-band Signals');
legend('Sub-band 1', 'Sub-band 2', 'Sub-band 3', 'Sub-band 4', 'Sub-band 5');
grid on;

%Added
f = 1:fs/length(testSignal):(fs/2);
op = abs(fft(testSignal));
op1 = op(1,1:end/2);
op2 = abs(fft(filterBank));
op3 = op2(1,1:end/2);
figure(2);
subplot(2,1,1);
plot(f(1,1:end-1),op1);
subplot(2,1,2);
plot(f(1,1:end-1),op3);


% Display frequency sub-band analysis
disp('Frequency Sub-band Analysis:');
for i = 1:numSubBands
    fprintf('Sub-band %d: Center Frequency = %d Hz, Bandwidth = %d Hz\n', i, centerFrequencies(i), bandwidths(i));
end
