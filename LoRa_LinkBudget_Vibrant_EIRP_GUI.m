function LoRa_LinkBudget_Vibrant_EIRP_GUI
    % --- RENK TANIMLAMALARI (Mavi - Mor - Pembe) ---
    colors.bg       = [0.95, 0.95, 1.00]; 
    colors.panel    = [0.30, 0.10, 0.55]; 
    colors.text_w   = [1.00, 1.00, 1.00]; 
    colors.button   = [1.00, 0.20, 0.60]; 
    colors.line_main= [0.00, 0.70, 1.00]; 
    colors.point_me = [1.00, 0.00, 0.50]; 
    colors.fill     = [0.60, 0.40, 0.90]; 
    colors.margin   = [1.00, 0.90, 0.00]; 
    colors.cyan     = [0.00, 1.00, 1.00]; % Yeni: EIRP için Camgöbeği

    % Ana Figür Penceresi
    fig = uifigure('Name', 'LoRa Link Bütçesi & EIRP Analizörü', ...
        'Position', [100 50 900 750], 'Color', colors.bg);

    % Grid Layout (Düzen)
    g = uigridlayout(fig, [1, 2]);
    g.ColumnWidth = {'1x', '2x'};

    % --- SOL PANEL ---
    pnlLeft = uipanel(g, 'Title', 'Parametreler', 'FontSize', 14, ...
        'BackgroundColor', colors.panel, ... 
        'ForegroundColor', 'white', ...
        'FontWeight', 'bold');
    
    % --- GİRDİLER (Konumları aynı) ---
    
    % 1. Frekans
    uilabel(pnlLeft, 'Position', [20 600 150 20], 'Text', 'Frekans (MHz):', 'FontColor', colors.text_w);
    efFreq = uieditfield(pnlLeft, 'numeric', 'Position', [180 600 80 20], 'Value', 868); 
    
    % 2. Tx Güç
    uilabel(pnlLeft, 'Position', [20 560 150 20], 'Text', 'Tx Gücü (dBm):', 'FontColor', colors.text_w);
    efTxPower = uieditfield(pnlLeft, 'numeric', 'Position', [180 560 80 20], 'Value', 22);
    
    % 3. Tx Kazanç
    uilabel(pnlLeft, 'Position', [20 520 150 20], 'Text', 'Tx Anten (dBi):', 'FontColor', colors.text_w);
    efTxGain = uieditfield(pnlLeft, 'numeric', 'Position', [180 520 80 20], 'Value', 3);
    
    % 4. Rx Kazanç
    uilabel(pnlLeft, 'Position', [20 480 150 20], 'Text', 'Rx Anten (dBi):', 'FontColor', colors.text_w);
    efRxGain = uieditfield(pnlLeft, 'numeric', 'Position', [180 480 80 20], 'Value', 3);

    % 5. Hassasiyet
    uilabel(pnlLeft, 'Position', [20 440 150 20], 'Text', 'Hassasiyet (dBm):', 'FontColor', [1 0.7 0.7], 'FontWeight', 'bold');
    efSens = uieditfield(pnlLeft, 'numeric', 'Position', [180 440 80 20], 'Value', -120, 'FontColor', 'red');
    
    % 6. Mesafe
    uilabel(pnlLeft, 'Position', [20 400 150 20], 'Text', 'Mesafe (Metre):', 'FontColor', colors.text_w);
    efDist = uieditfield(pnlLeft, 'numeric', 'Position', [180 400 80 20], 'Value', 500);
    
    % 7. Ölçülen Değer
    uilabel(pnlLeft, 'Position', [20 360 150 20], 'Text', 'Ölçülen RSSI:', 'FontWeight', 'bold', 'FontColor', colors.text_w);
    efMeasured = uieditfield(pnlLeft, 'numeric', 'Position', [180 360 80 20], 'Value', -90);

    % Hesapla Butonu
    btnCalc = uibutton(pnlLeft, 'push', 'Position', [20 310 240 40], ...
        'Text', 'ANALİZ ET', 'FontSize', 16, 'FontWeight', 'bold', ...
        'BackgroundColor', colors.button, ... 
        'FontColor', 'white', ...
        'ButtonPushedFcn', @(btn,event) calculateBudget());

    % --- SONUÇLAR (Genişletildi ve EIRP eklendi) ---
    uilabel(pnlLeft, 'Position', [20 280 200 20], 'Text', '--- SONUÇLAR ---', ...
        'FontWeight', 'bold', 'FontColor', [0.8 0.8 1]);
    
    % YENİ: EIRP Sonucu (En üste ekledim)
    lblEIRP = uilabel(pnlLeft, 'Position', [20 255 250 20], 'Text', 'EIRP: -- dBm', ...
        'FontColor', colors.cyan, 'FontWeight', 'bold');

    lblPathLoss = uilabel(pnlLeft, 'Position', [20 230 250 20], 'Text', 'Yol Kaybı: -- dB', 'FontColor', colors.text_w);
    
    lblTheoRSSI = uilabel(pnlLeft, 'Position', [20 205 250 20], 'Text', 'Teorik RSSI (Pr): -- dBm', ...
        'FontColor', [0.4 1 0.4]);
    
    lblMargin = uilabel(pnlLeft, 'Position', [20 175 250 25], 'Text', 'LINK MARJI: -- dB', ...
        'FontColor', colors.margin, 'FontSize', 14, 'FontWeight', 'bold');
    
    lblDiff = uilabel(pnlLeft, 'Position', [20 150 250 20], 'Text', 'Sapma: - dB', 'FontColor', colors.text_w);
    
    lblStatus = uilabel(pnlLeft, 'Position', [20 120 250 20], 'Text', 'Durum: -', 'FontWeight', 'bold', 'FontColor', [0.8 0.8 0.8]);

    % --- GÜNCELLENMİŞ FORMÜLLER ---
    uilabel(pnlLeft, 'Position', [20 90 250 20], 'Text', '--- FORMÜLLER ---', ...
        'FontWeight', 'bold', 'FontColor', [0.5 0.8 1], 'HorizontalAlignment', 'center');

    % Yeni Formüller (EIRP ve Pr dahil)
    formula_text = { ...
        '$$ EIRP = P_{tx} + G_{tx} $$'; ...                             % EIRP Formülü
        '$$ L_{path} = 20\log(d) + 20\log(f) - 27.55 $$'; ...           % FSPL
        '$$ P_{rx} = EIRP - L_{path} + G_{rx} $$'; ...                  % Alınan Güç (RSSI)
        '$$ Margin = P_{rx} - Sensitivity $$' ...                       % Marj
    };

    uilabel(pnlLeft, 'Position', [10 5 280 85], ...
        'Text', formula_text, ...
        'Interpreter', 'latex', ... 
        'FontColor', 'white', ...
        'FontSize', 13, ...
        'HorizontalAlignment', 'center');


    % --- SAĞ PANEL (GRAFİK) ---
    ax = uiaxes(g);
    ax.BackgroundColor = [1 1 1];
    title(ax, 'Link Bütçesi ve Marj Analizi', 'Color', colors.panel, 'FontSize', 14);
    xlabel(ax, 'Mesafe (Metre)');
    ylabel(ax, 'Sinyal Gücü (dBm)');
    grid(ax, 'on');
    ax.GridColor = [0.5 0 0.5];
    ax.GridAlpha = 0.2;

    % --- HESAPLAMA FONKSİYONU ---
    function calculateBudget()
        % Değerleri Al
        freq = efFreq.Value;     
        Ptx = efTxPower.Value;   
        Gtx = efTxGain.Value;    
        Grx = efRxGain.Value;
        sens = efSens.Value; 
        d_user = efDist.Value;   
        rssi_meas = efMeasured.Value;

        if d_user <= 0; d_user=1; end

        % --- HESAPLAMALAR ---
        
        % 1. EIRP Hesabı (Yeni)
        % EIRP = Verici Gücü + Verici Anten Kazancı
        EIRP = Ptx + Gtx;

        % 2. Yol Kaybı (FSPL)
        calc_fspl = @(d, f) 20*log10(d) + 20*log10(f) - 27.55;
        L_path = calc_fspl(d_user, freq);
        
        % 3. Link Bütçesi (Teorik RSSI / Pr)
        % Pr = EIRP - Yol Kaybı + Alıcı Anten Kazancı
        rssi_theo = EIRP - L_path + Grx;
        
        % 4. Marj ve Fark
        link_margin = rssi_theo - sens;
        diff = abs(rssi_theo - rssi_meas);
        
        % --- SONUÇLARI YAZDIR ---
        lblEIRP.Text     = sprintf('EIRP: %.2f dBm', EIRP); % Yeni Sonuç
        lblPathLoss.Text = sprintf('Yol Kaybı (L): %.2f dB', L_path);
        lblTheoRSSI.Text = sprintf('Teorik RSSI (Pr): %.2f dBm', rssi_theo);
        
        lblMargin.Text = sprintf('LINK MARJI: %.2f dB', link_margin);
        if link_margin > 0
            lblMargin.FontColor = colors.margin;
        else
            lblMargin.FontColor = [1 0.2 0.2];
        end
        
        lblDiff.Text = sprintf('Sapma: %.2f dB', diff);
        
        if diff < 10
            lblStatus.Text = 'Durum: MÜKEMMEL';
            lblStatus.FontColor = [0 1 0.5];
        elseif diff < 20
            lblStatus.Text = 'Durum: NORMAL';
            lblStatus.FontColor = [1 0.8 0];
        else
            lblStatus.Text = 'Durum: KÖTÜ / KOPUK';
            lblStatus.FontColor = [1 0.3 0.3];
        end

        % --- GRAFİK ÇİZİMİ ---
        cla(ax); hold(ax, 'on');
        d_range = 10:10:(d_user*2); 
        if d_range(end) < 2000; d_range = 10:10:2000; end
        
        fspl_range = calc_fspl(d_range, freq);
        rssi_curve = EIRP - fspl_range + Grx; % EIRP kullanarak çizim
        
        plot(ax, d_range, rssi_curve, 'LineWidth', 2.5, 'Color', colors.line_main, 'DisplayName', 'Teorik Eğri');
        yline(ax, sens, '--', 'Color', [1 0 0.4], 'DisplayName', 'Eşik (Hassasiyet)', 'LineWidth', 1.5);
        
        plot(ax, d_user, rssi_theo, 'o', 'MarkerFaceColor', colors.panel, 'MarkerEdgeColor', 'none', ...
            'MarkerSize', 8, 'DisplayName', 'Teorik Nokta');
        plot(ax, d_user, rssi_meas, 's', 'MarkerFaceColor', colors.point_me, 'MarkerEdgeColor', 'none', ...
            'MarkerSize', 10, 'DisplayName', 'Ölçülen Değer');

        x_fill = [d_range, fliplr(d_range)];
        y_fill = [rssi_curve, repmat(sens, 1, length(d_range))];
        fill(ax, x_fill, y_fill, colors.fill, 'FaceAlpha', 0.15, 'EdgeColor', 'none', 'DisplayName', 'Marj Alanı');

        legend(ax, 'Location', 'northeast', 'TextColor', 'black');
        hold(ax, 'off');
    end
end
