clc;
clear;
close all;

% Read retinal image
img = imread('C:\Users\Tharikha Prabhu\Desktop\VIT\Projects\ARB\data\29_training.tif');

% Display original image
figure;
imshow(img);
title('Original Retinal Fundus Image');
