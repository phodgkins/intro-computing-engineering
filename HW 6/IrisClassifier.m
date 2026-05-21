function [accuracy,speciesAvgDP] = IrisClassifier(isPlotted)
% This function computes the normalized dot products of three different
% datasets in order to classify differnt flower species

load irisData.mat
speciesAvgDP = zeros(1,3);

speciesAvgDP(1) = NormalizedDotProduct(averageSetosa, averageVersicolor);

speciesAvgDP(2) = NormalizedDotProduct(averageSetosa, averageVirginica);

speciesAvgDP(3) = NormalizedDotProduct(averageVersicolor, averageVirginica);

for i = 1:150
  petalWidth = irisFeatures(1+4*(i-1));
  petalLength = irisFeatures(2+4*(i-1));
  sepalWidth = irisFeatures(3+4*(i-1));
  sepalLength = irisFeatures(4+4*(i-1));
    
    data = [petalWidth, petalLength, sepalWidth, sepalLength];
    
    compareS = NormalizedDotProduct(data, averageSetosa);
    compareVe = NormalizedDotProduct(data, averageVersicolor);
    compareVi = NormalizedDotProduct(data, averageVirginica);
    
    comparaison = [abs(compareS - 1), abs(compareVi - 1), abs(compareVe - 1)];
    
    if min(comparaison) == abs(compareS -1)
        estimatedSpecies(i) = 1;
    elseif min(comparaison) == abs(compareVe -1)
        estimatedSpecies(i) = 2;
    else
        estimatedSpecies(i) = 3;
    end
end

accuracyVector = trueSpecies==estimatedSpecies;
accuracy = 100 * sum(accuracyVector) / length(trueSpecies);

fprintf("Percent Accuracy: %0.1f \n", accuracy);

if (isPlotted == true)
    plot(1:150, estimatedSpecies, 's');
    
    title("Flower Classification")
    xlabel("Flower Number");
    ylabel("Estimated Species");
end

% The method has errors whenever a flower is slightly too far from the
% average dimensions of the flower, so if the standard deviation for a
% certain species of flower is too high, then the function will have a hard
% time quantifying whether this flower is one species or another.
    
    