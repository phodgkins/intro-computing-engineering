function textOut = FlipEvensInText(textIn)
evens = textIn(2:2:end);
newEvens = fliplr(evens);
textIn(2:2:end) = newEvens;
textOut= textIn