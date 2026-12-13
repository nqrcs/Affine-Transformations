clc; clear; close all;

%% Încarcă imaginea color
img = imread('imagine.jpg'); % pune imaginea ta
[h, w, c] = size(img);

num_steps = 50; % cadre pentru animatie

%% 1. Translatie animata vizibila
figure('Name','Translatie');
tx = 200; ty = 150; % distanta finala

for k = 1:num_steps
    dx = round(tx * k/num_steps);
    dy = round(ty * k/num_steps);
    
    img_translata = zeros(h, w, c, 'uint8');
    
    x_range_src = max(1,1+dx):min(w, w+dx);
    y_range_src = max(1,1+dy):min(h, h+dy);
    x_range_dst = max(1,1-dx):min(w, w-dx);
    y_range_dst = max(1,1-dy):min(h, h-dy);
    
    img_translata(y_range_dst, x_range_dst, :) = img(y_range_src, x_range_src, :);
    
    imshow(img_translata);
    title('Translatie animata');
    drawnow;
end
disp('Apasa un buton pentru urmatoarea transformare...');
pause;

%% 2. Rotatie animata cu fundal negru
figure('Name','Rotatie');
theta_final = 90; 
[cx, cy] = deal((w+1)/2, (h+1)/2);
[X, Y] = meshgrid(1:w, 1:h);

for k = 1:num_steps
    theta = deg2rad(theta_final * k/num_steps);
    Xr =  cos(theta)*(X - cx) + sin(theta)*(Y - cy) + cx;
    Yr = -sin(theta)*(X - cx) + cos(theta)*(Y - cy) + cy;
    
    Xr_round = round(Xr); Yr_round = round(Yr);
    mask = Xr_round >=1 & Xr_round <= w & Yr_round >=1 & Yr_round <= h;
    
    img_rotata = zeros(h, w, c, 'uint8');
    for ch = 1:c
        tmp = zeros(h*w,1,'uint8');
        idx_dst = find(mask);
        idx_src = sub2ind([h w], Yr_round(mask), Xr_round(mask));
        tmp(idx_dst) = img(idx_src + (ch-1)*h*w);
        img_rotata(:,:,ch) = reshape(tmp, h, w);
    end
    
    imshow(img_rotata);
    title('Rotatie animata');
    drawnow;
end
disp('Apasa un buton pentru urmatoarea transformare...');
pause;

%% 3. Scalare animata vectorizata
figure('Name','Scalare');
sx_final = 1.5; sy_final = 0.5;

for k = 1:num_steps
    sx = 1 + (sx_final - 1)*k/num_steps;
    sy = 1 + (sy_final - 1)*k/num_steps;
    
    [Xq, Yq] = meshgrid(linspace(1, w, round(w*sx)), linspace(1, h, round(h*sy)));
    Xq = min(max(round(Xq),1),w);
    Yq = min(max(round(Yq),1),h);
    
    img_scalata = zeros(size(Yq,1), size(Xq,2), c, 'uint8');
    for ch = 1:c
        idx = sub2ind([h w], Yq(:), Xq(:));
        img_scalata(:,:,ch) = reshape(img(idx + (ch-1)*h*w), size(Yq));
    end
    
    canvas = zeros(h, w, c, 'uint8');
    h2 = size(img_scalata,1); w2 = size(img_scalata,2);
    y_start = max(1, floor((h - h2)/2)+1);
    x_start = max(1, floor((w - w2)/2)+1);
    y_end = min(h, y_start+h2-1);
    x_end = min(w, x_start+w2-1);
    y_img_end = y_end - y_start +1;
    x_img_end = x_end - x_start +1;
    canvas(y_start:y_end, x_start:x_end, :) = img_scalata(1:y_img_end, 1:x_img_end, :);
    
    imshow(canvas);
    title('Scalare animata');
    drawnow;
end
disp('Apasa un buton pentru urmatoarea transformare...');
pause;

%% 4. Forfecare animata
figure('Name','Forfecare');
kx_final = 0.5; % forfecare pe X
ky_final = 0.3; % forfecare pe Y

[X, Y] = meshgrid(1:w, 1:h);
for k = 1:num_steps
    kx = kx_final * k/num_steps;
    ky = ky_final * k/num_steps;
    
    Xf = X + kx*Y;
    Yf = Y + ky*X;
    
    Xf_round = round(Xf); Yf_round = round(Yf);
    mask = Xf_round >=1 & Xf_round <= w & Yf_round >=1 & Yf_round <= h;
    
    img_sheared = zeros(h, w, c, 'uint8');
    for ch = 1:c
        tmp = zeros(h*w,1,'uint8');
        idx_dst = find(mask);
        idx_src = sub2ind([h w], Yf_round(mask), Xf_round(mask));
        tmp(idx_dst) = img(idx_src + (ch-1)*h*w);
        img_sheared(:,:,ch) = reshape(tmp, h, w);
    end
    
    imshow(img_sheared);
    title('Forfecare animata');
    drawnow;
end
disp('Apasa un buton pentru urmatoarea transformare...');
pause;

%% 5. Reflexie orizontala animata (aceeasi viteza)
figure('Name','Reflectie orizontala');

for k = 1:num_steps
    p = round(w * k / num_steps); % cat din imagine e reflectat
    
    canvas = img;
    canvas(:,1:p,:) = img(:,w:-1:(w-p+1),:);
    
    imshow(canvas);
    title('Reflectie orizontala animata');
    drawnow;
end

disp('Apasa un buton pentru urmatoarea transformare...');
pause;


%% 6. Reflexie verticala animata (aceeasi viteza)
figure('Name','Reflectie verticala');

for k = 1:num_steps
    p = round(h * k / num_steps);
    
    canvas = img;
    canvas(1:p,:,:) = img(h:-1:(h-p+1),:,:);
    
    imshow(canvas);
    title('Reflectie verticala animata');
    drawnow;
end

disp('Animatii finalizate!');

