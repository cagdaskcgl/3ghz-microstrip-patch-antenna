

clear; clc; close all;

hedefFrekans = 2.4e9;      
malzemeTipi  = 'FR4';       
malzemeKalinlik = 0.0016;   

fprintf('Anten tasarlanıyor, lütfen bekleyin...\n');

sub = dielectric(malzemeTipi);
sub.Thickness = malzemeKalinlik;

ant = design(patchMicrostrip, hedefFrekans);
ant.Substrate = sub;

ant.GroundPlaneLength = ant.Length * 2; 
ant.GroundPlaneWidth  = ant.Width * 2;

figure('Name', 'Anten 3D Görünümü', 'NumberTitle', 'off');
show(ant);
title(['3D Tasarım: ' num2str(hedefFrekans/1e9) ' GHz Patch Anten']);

figure('Name', 'Yönlülük Analizi', 'NumberTitle', 'off');
pattern(ant, hedefFrekans);
title('Radyasyon Deseni (Kırmızı bölge yayın yönüdür)');

figure('Name', 'Bant Genişliği (S11)', 'NumberTitle', 'off');
freqRange = hedefFrekans * (0.9 : 0.01 : 1.1); % %10 altı ve üstü
s = sparameters(ant, freqRange);
rfplot(s);
yline(-10, 'r--', 'Çalışma Sınırı (-10dB)');
title('S11 Grafiği (-10dB altı çalışır)');
legend('S11', 'Eşik Değeri');

fprintf('\n\n======================================================\n');
fprintf('   ANTEN ÜRETİM BOYUTLARI (%.2f GHz - %s)\n', hedefFrekans/1e9, malzemeTipi);
fprintf('======================================================\n');
fprintf('1. BAKIR PLAKET (Kesilecek Parça):\n');
fprintf('   -------------------------------\n');
fprintf('   Toplam Boy (Ground L):   %.2f mm\n', ant.GroundPlaneLength * 1000);
fprintf('   Toplam En  (Ground W):   %.2f mm\n', ant.GroundPlaneWidth * 1000);
fprintf('\n');
fprintf('2. YAMA (PATCH) (Üstte Kalacak Bakır):\n');
fprintf('   -------------------------------\n');
fprintf('   Yama Boyu (L):           %.2f mm\n', ant.Length * 1000);
fprintf('   Yama Eni  (W):           %.2f mm\n', ant.Width * 1000);
fprintf('\n');
fprintf('3. BESLEME NOKTASI (Delik Yeri):\n');
fprintf('   -------------------------------\n');
fprintf('   Antenin tam merkezinden;\n');
fprintf('   X ekseninde kaydırma:    %.2f mm\n', ant.FeedOffset(1) * 1000);
fprintf('   Y ekseninde kaydırma:    %.2f mm\n', ant.FeedOffset(2) * 1000);
fprintf('\n   (İPUCU: Yama tam ortalanmışsa, plaketin merkezinden\n');
fprintf('    X kadar sağa/sola gidip deliği delin.)\n');
fprintf('======================================================\n');