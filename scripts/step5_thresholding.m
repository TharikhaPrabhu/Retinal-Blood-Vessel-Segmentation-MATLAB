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

% Morphological background removal
se = strel('disk',15);
background = imopen(G_enhanced, se);
vessel_enhanced = G_enhanced - background;
vessel_enhanced = mat2gray(vessel_enhanced);

% ---- THRESHOLDING ----
% Compute global threshold using Otsu
level = graythresh(vessel_enhanced);

% Convert to binary image
vessel_binary = imbinarize(vessel_enhanced, level);

% Display results
figure;

subplot(1,3,1);
imshow(vessel_enhanced);
title('Vessel Enhanced Image');

subplot(1,3,2);
imshow(vessel_binary);
title('Binary Vessel Map');

subplot(1,3,3);
imhist(vessel_enhanced);
title('Histogram of Enhanced Image');
