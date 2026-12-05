%% EMG statistics per force level
% Medical Measurement Lab, Hochschule Trier, SS 2025
% Excerpt of the analysis script from the lab report.
% Expects LabChart export variables: data, datastart, dataend
% (channel 1: grip force, channel 2: biceps, channel 3: triceps)
% and segment_columns_in_matrix / num_segments for the force levels.

mean_bizeps  = zeros(1, num_segments);
std_bizeps   = zeros(1, num_segments);
var_bizeps   = zeros(1, num_segments);
mean_trizeps = zeros(1, num_segments);
std_trizeps  = zeros(1, num_segments);
var_trizeps  = zeros(1, num_segments);
measured_forces_N = zeros(1, num_segments);
std_gripforce = zeros(1, num_segments);
var_gripforce = zeros(1, num_segments);

for i = 1:num_segments
    col = segment_columns_in_matrix(i);

    % --- Grip force (N) ---
    s = datastart(1, col); e = dataend(1, col);
    if s > 0 && e <= numel(data) && s <= e
        seg = data(s:e);
        measured_forces_N(i) = mean(seg);
        std_gripforce(i) = std(seg);
        var_gripforce(i) = var(seg);
    else
        measured_forces_N(i) = NaN;
        continue;
    end

    % --- Biceps EMG (mV) ---
    s = datastart(2, col); e = dataend(2, col);
    if s > 0 && e <= numel(data) && s <= e
        seg_mV = data(s:e) * 1000;
        mean_bizeps(i) = mean(abs(seg_mV));
        std_bizeps(i)  = std(seg_mV);
        var_bizeps(i)  = var(seg_mV);
    else
        mean_bizeps(i) = NaN; std_bizeps(i) = NaN; var_bizeps(i) = NaN;
    end

    % --- Triceps EMG (mV) ---
    s = datastart(3, col); e = dataend(3, col);
    if s > 0 && e <= numel(data) && s <= e
        seg_mV = data(s:e) * 1000;
        mean_trizeps(i) = mean(abs(seg_mV));
        std_trizeps(i)  = std(seg_mV);
        var_trizeps(i)  = var(seg_mV);
    else
        mean_trizeps(i) = NaN; std_trizeps(i) = NaN; var_trizeps(i) = NaN;
    end
end

%% Plot: biceps EMG for all loads
masses = [0.5, 1, 2, 5];
samplerate = 1000;
colors = lines(numel(masses));
figure('Color', 'w'); hold on; grid on;
title('Biceps EMG for all loads');
for i = 1:numel(datastart)
    segment = data(datastart(i):dataend(i));
    if mod(length(segment), 2) ~= 0
        segment = segment(1:end-1);
    end
    bizeps = segment(1:2:end) * 1000;
    t = (0:length(bizeps)-1) / samplerate;
    plot(t, bizeps, 'Color', colors(i,:), 'LineWidth', 1.2, ...
        'DisplayName', sprintf('%.1f kg', masses(i)));
end
xlabel('Time [s]'); ylabel('Amplitude [mV]');
legend('show', 'Location', 'northeast'); hold off;
