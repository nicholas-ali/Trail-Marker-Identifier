function result = FindMarkers(fn_in)
    % this is the main function for this project. it will create circles
    % around the markers of the input image and return the number of
    % markers it found within the image. the number of markers was used
    % primarily for testing


    im_og = imread(fn_in);
    im = im2double(imread(fn_in));

    % preprocess image to make colors more uniform across dataset, it will
    % let us find yellow easier 
    im = rgb2lab(im);
    l = im(:, :, 1) / 100;
    l = adapthisteq(l);
    im(: ,:, 1) = l * 100;
    im = lab2rgb(im);
    
    % convert to hsv and split to mask yellow pixel in the image
    im = rgb2hsv(im);
    [h, s, v] = imsplit(im);
    

    % get yellow pixels
    y_mask = (h > 0.12 & h < 0.17) & (s > 0.55) & (v > 0.65);

    % morphological operations to close gaps and get rid of noise of random
    % pixel regions that are small
    mask = imopen(y_mask, strel('disk', 3));
    mask = imclose(mask, strel('disk', 3));
    mask = imfill(mask, 'holes');
    mask = imopen(mask, strel('disk', 2));
    mask = imclose(mask, strel('disk', 2));
    mask = imfill(mask, 'holes');
    % final big dilation to make circles clear
    mask = imdilate(mask, strel('disk', 30));
  

    % use bwlabels to get regions of the mask
    l = bwlabel(mask);
    
    % list of regions in the mask, makes sure they're different so nothing
    % is counted multiple times
    labels = unique(l(l > 0));
    final = [];
    
    for j = 1:length(labels)
        label = labels(j);
    
        % pixel indices of this region
        pixels = (l == label);
        % number of pixels in region
        pixel_sum = sum(pixels(:));
        % number of yellow pixels in region
        count = sum(y_mask(pixels));
        % fraction of pixels that were yellow
        yellow_fraction = count / pixel_sum;
    
        % keep region if its big and yellow enough
        if pixel_sum > 200 && yellow_fraction > 0.15
            final(end+1) = label;
        end
    end
    
    % only keep final regions in mask
    mask = ismember(l, final);

    
    % display circles over final regions on the original image
    stats = regionprops(mask, 'Centroid', 'EquivDiameter');
    imshow(im_og);
    hold on;

    for i = 1:length(stats)
        % get center and radius from regionprops
        center = stats(i).Centroid;
        % use diameter as radius since we want the circles to be twice the
        % size of the markers
        radius = stats(i).EquivDiameter;

        % draw circle at cetner with radius
        viscircles(center, radius, 'LineWidth', 2, 'Color', [1, 0.5, 0]);
    end

    hold off;
    
    % return final number of markers found; used for testing
    result = length(stats);

    end