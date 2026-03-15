clc;
close all;
clear all;

% Audio file reader to read a speech file
afr = dsp.AudioFileReader('D:\HAdoc\Matlab_Programs\NR\290524\ip_sig_diesel-loco_idling&departing16335.wav');
% afr = dsp.AudioFileReader('diesel-loco_idling&departing16335.wav');
fs = afr.SampleRate;

% Audio frames will be of 20 ms duration, with 75% overlap between successive frames
% frameSize = ceil(20e-3*fs);
frameSize = ceil(15e-3*fs);
overlapSize = ceil(0.75*frameSize);
hopSize = frameSize-overlapSize;
afr.SamplesPerFrame = hopSize;

% VAD to detect the presence of speech
vad = voiceActivityDetector('FFTLength', 1024);

% Input buffer to manage overlapping between audio frames
inputBuffer = dsp.AsyncBuffer('Capacity', frameSize);

% Scope to plot the audio signal and corresponding probability of speech
% presence as detected by the VAD
scope = timescope('SampleRate',fs,'TimeSpanSource','property', ...
      'TimeSpan',3,'YLimits',[-1.5, 1.5],...
      'ChannelNames',{'Audio','Probability of presence of speech','Boll output'});

% Audio device writer to play the audio through sound card
player = audioDeviceWriter('SampleRate', fs);
loop_cnt = 0;
pHold = ones(hopSize, 1);
ip_sig_len = [];
prob_op = [];
ip_sig_ref = [];
while(and(~isDone(afr) , (loop_cnt < 1000)))
    loop_cnt = loop_cnt+1;
    % Read from audio file and save the samples into an input buffer
    x = afr();
    n = write(inputBuffer, x);
    ip_sig_ref = [ip_sig_ref; x];

    % Read a frame from the buffer with specified overlap from the previous frame
    overlappedInput = read(inputBuffer, frameSize, overlapSize);

    % Get the probability of speech presence
    p = vad(overlappedInput);

    % Hold the probability value for the length of the new samples. This makes
    % sure that the audio plot is consistent with the plot of speech presence probability
    pHold(end) = p;

    %NR reduction algorithm
    % overlappedInput = overlappedInput';
%     filteredSignal = SSBoll79(overlappedInput,fs,p);
    scope(x, pHold)%, filteredSignal);

    % Play the audio through sound card
    player(x);

    % Save the result for plotting the next time
    pHold(:) = p;
    prob_op = [prob_op; pHold];
    ip_sig_len(loop_cnt,1) = length(x);
end
release(player);