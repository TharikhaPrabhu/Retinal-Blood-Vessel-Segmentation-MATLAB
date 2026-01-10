clc;
clear;
close all;

% Read image
img = imread('C:\Users\Tharikha Prabhu\Desktop\VIT\Projects\ARB\data\29_training.tif');

% Separate RGB channels
R = img(:,:,1);
G = img(:,:,2);
B = img(:,:,3);

% Display channels
figure;

subplot(1,3,1);
imshow(R);
title('Red Channel');

subplot(1,3,2);
imshow(G);
title('Green Channel');

subplot(1,3,3);
imshow(B);
title('Blue Channel');
