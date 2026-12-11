function exportall(livescripts, options)
  % Run this function file directly to export livescripts to html and/or pdf. 
  arguments
    livescripts (1,:) string {mustBeValidVariableName,mustBeNonempty} ...
      = ["Main"];%, "PreLab", "WarmUp"];
    options.OutputFolder {mustBeTextScalar,mustBeNonzeroLengthText} ...
      = "html";
    options.Format (1,:) string {mustBeNonzeroLengthText,mustBeNonempty} ...
      = ["html"];%, "pdf"];
    options.PlainTextLiveScripts (1,1) logical ...
      = true;
    options.PostProcessHtml (1,1) logical ...
      = true; % requires uv / python
    options.Publish (1,:) string {mustBeValidVariableName} ...
      = ["syn_sin", "syn_cos", "hamwin", "triwin"];%, "overlap50"];
  end

  if options.PlainTextLiveScripts
    ext = ".m";
  else
    ext = ".mlx";
  end

  for script = livescripts
    for fmt = options.Format
      source = script + ext;
      target = fullfile(options.OutputFolder, script + "." + fmt);
      disp("Exporting " + source + " to " + target + "...");
      export(source, target, Format = char(fmt));
    end
  end

  disp '...done.';

  if ~isempty(options.Publish)
    publishall(options.Publish, ...
      OutputFolder = options.OutputFolder, Format = options.Format);
  end

  if any(ismember(options.Format, "html")) && options.PostProcessHtml
    % check for `uv` before running
    [status, ~] = system("uv --version");

    if status == 0
      scripts = strjoin(livescripts, " "); 
      plains = strjoin(options.Publish, " "); 
      cmd = "cd html && uv run post.py " + scripts + " -p " + plains; 
      disp(newline + "!" + cmd); 
      system(cmd); 
    else
      disp '`uv` required for html post-processing.';
    end
  end
end
