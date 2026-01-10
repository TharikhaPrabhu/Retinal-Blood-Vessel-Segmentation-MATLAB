clc;
clear;
close all;

% Read image
img = imread('C:\Users\Tharikha Prabhu\Desktop\VIT\Projects\ARB\data\29_training.tif');

% Green channel
G = img(:,:,2);
G = im2double(G);

% CLAHE
G_enhanced = adapthisteq(G, ...
    'NumTiles',[8 8], ...
    'ClipLimit',0.01);

% Background removal
se_bg = strel('disk',15);
background = imopen(G_enhanced, se_bg);
vessel_enhanced = G_enhanced - background;
vessel_enhanced = mat2gray(vessel_enhanced);

% Thresholding
level = graythresh(vessel_enhanced);
vessel_binary = imbinarize(vessel_enhanced, level);

% ---- CLEANUP ----

% 1. Remove small noise objects
vessel_clean = bwareaopen(vessel_binary, 100);

% 2. Close small gaps in vessels
se_close = strel('disk',2);
vessel_clean = imclose(vessel_clean, se_close);


% Display results
figure;

subplot(1,3,1);
imshow(vessel_binary);
title('Before Cleanup');

subplot(1,3,2);
imshow(vessel_clean);
title('After Cleanup');

subplot(1,3,3);
imshowpair(vessel_binary, vessel_clean, 'montage');
title('Before | After');


