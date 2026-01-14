function MakeDataset()
    % this file was used to make an imageDataset containing the images and
    % labels for each of them. I label each image on my own and put
    % everything in a csv


    % create options so the csv file doesn't get messed up by readtab;e
    % with its default settings. without these it misses data
    opts = detectImportOptions('image_labels.csv', 'NumHeaderLines', 0, 'ReadVariableNames', false);
    opts.Delimiter = ',';
    % set variable names which will also fix the dimensions of the table
    opts.VariableNames = {'filename', 'label'};
    labels = readtable('image_labels.csv', opts);

    imds = imageDatastore('images', 'FileExtensions', '.jpg');
    
    % add all the labels from the table to the imageDataset
    [~, idx] = ismember(imds.Files, labels.filename);
    imds.Labels = categorical(labels.label(idx));

    save('Imds.mat', 'imds');
end