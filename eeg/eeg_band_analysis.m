%% EEG band analysis per measurement condition
% Medical Measurement Lab, Hochschule Trier, SS 2025
% Excerpt of the analysis script from the lab report.
% Expects: x (EEG segment in uV), f/Pxx (power spectral density),
%          fA/A (amplitude spectrum) computed earlier in the script.

condName = 'Klassik leise';   % change per condition
outdir = fullfile(pwd, 'report_exports_final');
if ~exist(outdir, 'dir'), mkdir(outdir); end

% --- Band masks and band power (PSD) ---
mA = (f >= 8  & f <= 13);     % alpha band
mB = (f >= 13 & f <= 30);     % beta band
alpha_power = trapz(f(mA), Pxx(mA));   % uV^2
beta_power  = trapz(f(mB), Pxx(mB));   % uV^2

% --- Peaks and mean amplitude (amplitude spectrum) ---
mA2 = (fA >= 8  & fA <= 13);
mB2 = (fA >= 13 & fA <= 30);
[alpha_peak_amp, ia] = max(A(mA2));
alpha_peak_hz = fA(mA2); alpha_peak_hz = alpha_peak_hz(ia);
[beta_peak_amp, ib] = max(A(mB2));
beta_peak_hz = fA(mB2);  beta_peak_hz = beta_peak_hz(ib);
alpha_mean_amp = mean(A(mA2), 'omitnan');
beta_mean_amp  = mean(A(mB2), 'omitnan');
rms_uV = sqrt(mean(x.^2));

% --- Summary in the console ---
fprintf(['\n===== Summary: %s =====\n' ...
    'Alpha peak: %5.3f Hz, %5.3f uV | Beta peak: %5.3f Hz, %5.3f uV\n' ...
    'Alpha mean: %5.3f uV | Beta mean: %5.3f uV\n' ...
    'Alpha power: %6.3f uV^2 | Beta power: %6.3f uV^2 | RMS: %5.3f uV\n'], ...
    condName, alpha_peak_hz, alpha_peak_amp, beta_peak_hz, beta_peak_amp, ...
    alpha_mean_amp, beta_mean_amp, alpha_power, beta_power, rms_uV);

% --- Append results to an Excel table ---
T = table(string(condName), alpha_peak_hz, alpha_peak_amp, ...
    beta_peak_hz, beta_peak_amp, alpha_mean_amp, beta_mean_amp, ...
    alpha_power, beta_power, rms_uV, ...
    'VariableNames', {'Gruppe','Alpha_Peak_Hz','Alpha_Peak_uV', ...
    'Beta_Peak_Hz','Beta_Peak_uV','Alpha_Mean_uV','Beta_Mean_uV', ...
    'Alpha_Power_uV2','Beta_Power_uV2','RMS_uV'});
xlsx = fullfile(outdir, 'summary_append.xlsx');
try
    writetable(T, xlsx, 'WriteMode', 'append');   % R2020a+
catch
    writetable(T, xlsx, 'Sheet', regexprep(condName, '\W', '_'));
end

% --- Export open figures ---
figs = findall(0, 'Type', 'figure');
for k = 1:numel(figs)
    base = fullfile(outdir, sprintf('%s_fig%02d', regexprep(condName, '\W', '_'), k));
    exportgraphics(figs(k), [base '.png'], 'Resolution', 300);
end
fprintf('Saved summary and figures to: %s\n', outdir);
