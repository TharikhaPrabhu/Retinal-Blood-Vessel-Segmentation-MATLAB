clc;
clear;
close all;

% Read image
img = imread('C:\Users\Tharikha Prabhu\Desktop\VIT\Projects\ARB\data\29_training.tif');

% Extract green channel
G = img(:,:,2);
G = im2double(G);

% CLAHE preprocessing (same as before)
G_enhanced = adapthisteq(G, ...
    'NumTiles',[8 8], ...
    'ClipLimit',0.01);

% ---- MORPHOLOGICAL BACKGROUND ESTIMATION ----
% Structuring element (disk)
se = strel('disk', 15);

% Estimate background using opening
background = imopen(G_enhanced, se);

% Subtract background
vessel_enhanced = G_enhanced - background;

% Normalize result
vessel_enhanced = mat2gray(vessel_enhanced);

% ---- DISPLAY ----
figure;

subplot(1,3,1);
imshow(G_enhanced);
title('Enhanced Green Channel');

subplot(1,3,2);
imshow(background);
title('Estimated Background');

subplot(1,3,3);
imshow(vessel_enhanced);
title('Vessel Enhanced Image');
