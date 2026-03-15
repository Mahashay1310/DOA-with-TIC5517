clc;
close all;
clear all;

% Ip = readtable('DS0001AAAAA.csv')
% Ip = readtable('DS0001ABBCD.csv')
Ip = readtable('CGGMQWYWR.csv')
 
y = Ip(29:end,2);
X = table2array(y);

fs = 5000;

filename = 'OutputAudio1.wav';
audiowrite(filename,X,fs);

disp('End');

% sound(4*X,1000,16);

% filePath = 'D:\HAdoc\Matlab_Programs\Testing\250324\testfile2.wav';


% Use audioread to read the audio data and the sample rate
% [audioData, sampleRate] = audioread(filename);