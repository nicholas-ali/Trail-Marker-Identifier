function MarkerTester(mode)
    % this file is used for training and testing my model. it takes the
    % mode from the user and runs correspondingly, either train, test, or
    % both. shows the accuracy for each dataset


    % used for selecting mode for tester, could be train, test, or both
    train = false;
    test = false;

    if strcmp(mode, 'train')
        train = true;
    elseif strcmp(mode, 'test')
        test = true;
    else
        train = true;
        test = true;
    end

    % load imageDataset from MakeDataset
    % contains all of the images and the labels
    data = load('Imds.mat');
    imds = data.imds;
    % split data for training and testing
    [trainingSet, testSet] = splitEachLabel(imds, 0.8, 'randomized'); 
    
    % compare output of FindMarkers to the label for the image, increase
    % count by one if the label was correct and report accuracy
    % the same thing is done for the training set and test set
    if train
        tp = 0;
        tn = 0;
        fp = 0;
        fn = 0;
        for i = 1:length(trainingSet.Files)
            % get filename and add the correct prefix so the file is
            % recognized
            [~, name, ext] = fileparts(trainingSet.Files(i));
            file = strcat('images\', name, ext);

            out = FindMarkers(string(file));
            if out > 0
                if double(trainingSet.Labels(i))-1 > 0
                    tp = tp + 1;
                else
                    fp = fp + 1;
                end
            else
                if double(trainingSet.Labels(i))-1 > 0
                    fn = fn + 1;
                else
                    tn = tn + 1;
                end
            end
            % if FindMarkers(string(file)) == double(trainingSet.Labels(i))-1
            %     tp = tp + 1;
            % end
        end
        % training_acc = tp/length(trainingSet.Files);
        % fprintf('training accuracy: %d\n', training_acc);

        fprintf('tp: %d | fp: %d | fn: %d | tn: %d', tp, fp, fn, tn);
    end
    
    if test
        tp = 0;
        tn = 0;
        fp = 0;
        fn = 0;
        for i = 1:length(testSet.Files)
            [~, name, ext] = fileparts(testSet.Files(i));
            file = strcat('images\', name, ext);

            out = FindMarkers(string(file));
            if out > 0
                if double(trainingSet.Labels(i))-1 > 0
                    tp = tp + 1;
                else
                    fp = fp + 1;
                end
            else
                if double(trainingSet.Labels(i))-1 > 0
                    fn = fn + 1;
                else
                    tn = tn + 1;
                end
            end

            % if FindMarkers(string(file)) == double(testSet.Labels(i))-1
            %     tp = tp + 1;
            % end
        end
        % test_acc = tp/length(testSet.Files);
        % fprintf('test accuracy: %d\n', test_acc);

        fprintf('tp: %d | fp: %d | fn: %d | tn: %d', tp, fp, fn, tn)
    end
end
