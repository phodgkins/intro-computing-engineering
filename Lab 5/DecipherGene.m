function decodedGene = DecipherGene(geneName)
% function DecipherGene(geneName)
% given an input character vector representing a gene, loop 
% through it and, one at a time, print out the memnonic for 
% each amino acid that is encoded by the gene

% a) your code here; figure out # codons in geneName
numCodons = ((length(geneName)) / 3); 

for n = 1:numCodons
   thisCodon = geneName(((3*(n-1)) + 1):(3*n));
    
    % compare that string to dictionary and find a match
    aaMem = FindMatch(thisCodon); % this is a subfunction - see below
    
    % display it
    disp(aaMem);
    
    % and store it! put each memnonic in a new row
    % note, the line below works because aaMem is always
    % the same length (3 characters)
    decodedGene(n,:) = aaMem; % DON'T CHANGE ME
    
end

return


function aaMemnonic = FindMatch(thisCodon)

 aaMemnonic = 'xxx';
 % default to this - no match!

% loop over all 61 entries in codon dictionary, 
for ic = 1:61
   lookup = CodonLookup(ic);
   match = strcmp(lookup(1:3), thisCodon);
     if match == 1
         aaMemnonic = [lookup(5:7)];
     end
         
   % c) call codonLookup for codon number 'ic' (your code here)
    
   % d) if the codon you looked up matches 'thisCodon'.... 
   %    (your code here)
       
   %     e) then set aaMemnonic = the memnonic you just looked up
    
end

return