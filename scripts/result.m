clc;
close all;

% Read image
img = imread('C:\Users\Tharikha Prabhu\Desktop\VIT\Projects\ARB\data\29_training.tif');

% Green channel
G = img(:,:,2);
G = im2double(G);

% CLAHE
G_enhanced = adapthisteq(G, 'NumTiles',[8 8],'ClipLimit',0.01);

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


vessel_skeleton = bwmorph(vessel_clean, 'skel', Inf);

% Remove isolated skeleton fragments shorter than N pixels
cleanSkeleton = bwareaopen(vessel_skeleton, 50);


% ---- QUANTITATIVE METRICS ----

% Vessel density (area fraction)
vesselDensity = sum(vessel_clean(:)) / numel(vessel_clean);

% Total vessel length (from skeleton)
totalVesselLength = sum(cleanSkeleton(:));

% Branch points
branchPoints = bwmorph(cleanSkeleton, 'branchpoints');
numBranches = sum(branchPoints(:));

% Vessel width estimation
distanceMap = bwdist(~vessel_clean);
vesselWidths = 2 * distanceMap(cleanSkeleton);
avgVesselWidth = mean(vesselWidths);

figure('Name','Retinal Vessel Analysis Results','Color','w','Position',[100 100 1200 700]);

subplot(2,3,1);
imshow(G);
title('Original Green Channel','FontSize',11);

subplot(2,3,2);
imshow(G_enhanced);
title('CLAHE Enhanced Image','FontSize',11);

subplot(2,3,3);
imshow(vessel_enhanced);
title('Vessel Enhanced (Background Removed)','FontSize',11);

subplot(2,3,4);
imshow(vessel_binary);
title('Initial Binary Vessel Segmentation','FontSize',11);

subplot(2,3,5);
imshow(vessel_clean);
title('Cleaned Binary Vessel Map','FontSize',11);

subplot(2,3,6);
imshow(cleanSkeleton);
title('Skeletonized & Pruned Vessels','FontSize',11);

figure('Name','Branch Point Detection','Color','w');
imshow(cleanSkeleton);
hold on;
[y,x] = find(branchPoints);
plot(x,y,'r.','MarkerSize',8);
title('Detected Vessel Branch Points','FontSize',12);
hold off;
