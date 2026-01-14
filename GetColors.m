function GetColors(fn_in)
    % this file was used to the the colors of trail markers. it helped fine
    % tune the parameters of my yellow filter. this is the same code used
    % in the mahalanobis homework

    
    im = im2double(imread(fn_in));
    im = rgb2lab(im);
    % try to normalize the image since they will be normalized in
    % FindMarkers and if new images are used
    l = im(:, :, 1) / 100;
    l = adapthisteq(l);
    im(: ,:, 1) = l * 100;

    % show image and select points on the marker(s)
    figure('Position',[10 10 1024 768]);
    imagesc( lab2rgb(im) );
    axis image;
    zoom on;
    [x, y] = ginput();
    
    % output hsv values since I found it to be most helpful when
    % identifying markers
    im_hsv      = rgb2hsv( lab2rgb(im) );
    
    im_hue      = im_hsv(:,:,1);
    im_sat      = im_hsv(:,:,2);
    im_value    = im_hsv(:,:,3);

    indices  = sub2ind( size(im_hue), round(y), round(x) );
    hues     = im_hue( indices );
    sats     = im_sat( indices );
    values   = im_value( indices );

    disp(hues);
    disp(sats);
    disp(values);
end