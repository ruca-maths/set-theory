# latexmkrc for Axiomatic Set Theory Textbook Project (LuaHBTeX / ltjsbook / biber / upmendex)
$lualatex = 'lualatex -synctex=1 -interaction=nonstopmode -file-line-error %O %S';
$biber = 'biber %O %B';
$makeindex = 'upmendex %O -o %D %S';
$pdf_mode = 4;
$max_repeat = 5;
