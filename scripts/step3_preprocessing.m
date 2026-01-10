clc;
clear; 
close all;

img = imread('C:\Users\Tharikha Prabhu\Desktop\VIT\Projects\ARB\data\29_training.tif');
G = img(:,:,2);
% Convert to double for processing
G = im2double(G);

% Contrast enhancement using CLAHE
G_enhanced = adapthisteq(G, ...
    'NumTiles',[8 8], ...
    'ClipLimit',0.01);

% Display results
figure;

subplot(1,2,1);
imshow(G);
title('Original Green Channel');

subplot(1,2,2);
imshow(G_enhanced);
title('Enhanced Green Channel (CLAHE)');
