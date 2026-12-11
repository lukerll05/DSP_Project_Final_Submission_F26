function publishall(mscripts, options)
  % Run this function file directly to publish plain m-files to html and pdf.
  % NOTE: this is automatically run by `exportall.m`. 
  arguments
    mscripts (1,:) string {mustBeValidVariableName,mustBeNonempty} ...
      = ["syn_sin", "syn_cos", "hamwin", "triwin"];
    options.OutputFolder {mustBeTextScalar,mustBeNonzeroLengthText} ...
      = "html";
    options.Format (1,:) string {mustBeNonzeroLengthText} ...
      = ["html"];%, "pdf"];
  end
  
  for script = mscripts
    for fmt = options.Format
      source = script + ".m";
      target = fullfile(options.OutputFolder, script + "." + fmt);
      disp("Publishing " + source + " to " + target + "...");
      publish(source, format = fmt, ...
        outputDir = options.OutputFolder, ...
        evalCode = false); 
    end
  end
  
  disp '...done.';
end

