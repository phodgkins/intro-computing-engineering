function gene = RandomProtein(nAA)
% function gene = randomProtein(nAA)
% generates a character vector containing a random protein consisting
% of nAA amino acids, each of which is a 3-letter sequence 
% randomly selected from the 61 possible amino acids

listofAA = ['GCTGCCGCAGCGCGTCGCCGACGGAGAAGGAATAACGATGACTGTTGC' ...
    'CAACAGGAAGAGGGTGGCGGAGGGCATCACATTATCATACTTCTCCTACTGTTATTG'...
    'AAAAAGATGTTTTTCCCTCCCCCACCGTCTTCCTCATCGAGTAGCACTACCACAACG'...
    'TGGTATTACGTTGTCGTAGTG'];

gene = [];

% your code here: 
% initialize 'gene' to an empty string
% (YOUR CODE HERE)
for n = 1:nAA %loop over the desired number of amino acids
   % a
    r = randi([1 61]);
   % b
    start = (3*(r-1)) + 1;
    stop = 3*r;
   % c
   codon = listofAA(start:stop);
    
   % d
     gene = [gene codon];
end
    
gene = gene;

return

