# /// script
# requires-python = ">=3.14"
# dependencies = [
#     "beautifulsoup4>=4.15.0",
# ]
# ///

"""
This post-processing script makes some minor adjustments to the styling
in the MATLAB-generated html files and adds a nav header to each page;
obviously this is highly brittle and dependent on what MATLAB
currently (~2026) generates for its html output.

This script is automatically run by `exportall.m` if `uv` is installed
and available to the system/shell in MATLAB.
"""

import bs4, re

# MATLAB's current (~2026) html generation sometimes generates
# 	<span style="white-space: pre">
# 		<span>  </span>
# 		...
# 	</span>
# inside code blocks for indentation when the immediately following code text
# requires a syntax-highlighting color change. BeautifulSoup will collapse
# the whitespace-only text inside the inner span (currently, bsoup only
# preserves spaces inside <pre> and <textarea>). The following is a hacky work-
# around to prevent this collapsing inside spans.
from bs4.builder._htmlparser import HTMLParserTreeBuilder
class PreventSpanCollapse(HTMLParserTreeBuilder):
    DEFAULT_PRESERVE_WHITESPACE_TAGS = HTMLParserTreeBuilder.DEFAULT_PRESERVE_WHITESPACE_TAGS | {'span'}

def main(livescripts, mfiles):
    targets = {**dict.fromkeys(livescripts, True), **dict.fromkeys(mfiles, False)}

    for target, is_livescript in targets.items():
        source = target + '.html'
        print(f"Editing `{source}` in post...", end = '')

        try:
            with open(source) as file:
                soup = bs4.BeautifulSoup(file, builder = PreventSpanCollapse())
        except FileNotFoundError:
            print('file does not exist.')
            continue

        if soup.html.has_attr('data-post-processed'):
          print('file has already been edited.')
          continue

        soup.html['data-post-processed'] = None # no value needed for boolean attribute

        if len(targets) > 1:
          # Add a 'navigation bar' to the header with entries for each target file.
          def nav_link(page, current):
              if page != current:
                  return f'<a href="{page}.html"><span class="nav-text">{page}</span></a>'
              else:
                  return f'<span class="nav-current">{current}</span>'

          links = '\n'.join(nav_link(page, target) for page in targets.keys())

          header = bs4.BeautifulSoup(f"""
              <!-- ## Begin: additions by `post.py` -->
              <header>
                <nav>
                  {links}
                </nav>
              </header>
              <!-- ## End -->
          """, 'html.parser')

          soup.body.insert(0, header)

        # Add a 'back to top' anchor to the bottom of the page, if the page is long.
        if is_livescript: # the m-file pages are short enough
            footer = bs4.BeautifulSoup(f"""
                <!-- ## Begin: additions by `post.py` -->
                <footer>
                  <a href="#">Top</a>
                </footer>
                <!-- ## End -->
            """, 'html.parser')

            soup.body.append(footer)

        # Convert internal links between live scripts to internal links between html pages
        core_pattern = '|'.join(targets.keys())
        pat = re.compile(fr"(?:\./)?({core_pattern})\.m(?:lx)?")

        for anchor in soup.find_all('a', href = pat):
            anchor['href'] = pat.sub(r'\1.html', anchor['href'])

        # Special-case: fix internal links to './instructions.pdf' to '../instructions.pdf'
        pat = re.compile(r"\.(/instructions.pdf)")

        for anchor in soup.find_all('a', href = pat):
            anchor['href'] = pat.sub(r'..\1', anchor['href'])

        # Miscellaneous minor tweaks to margins, padding, etc.
        if is_livescript:
            # Matlab's export-to-html generates <h1> for the title, <h2> for Heading 1, <h3> for Heading 2, etc.
            soup.style.append("""
              /* ## Begin: additions by `post.py` */
              body, body div[class^="S"]  { font-size: 15px !important; }
              h1 { margin-bottom: 20px !important; }
              h2, h3, h4 { margin-top: 25px !important; margin-bottom: 10px !important; }
              body
                > div:first-of-type
                > h2:first-of-type, h3:first-of-type, h4:first-of-type { margin-top: 30px !important; }
              /* Remove 26px left-margin for text segments in new ver2026 exports, except lists/tables */
              div [class^="S"]:not(ol,ul,li,table,thead,tbody,tfoot,th,tr,td) {
                margin-left: 0px !important;
              }
              /* Change bullet style for ordered lists */
              ol { list-style: lower-alpha !important; margin-left: 36px !important}
              ol li::marker { content: "(" counter(list-item, lower-alpha) ") "; }
              ol li { padding-left: 6px !important; }
              /* Add some padding to table cells */
              th, td {
                padding: 3px 12px !important;
              }
              /* this anchor color is used by m-files and its a little nicer than the default blue */
              a { color: #005fce; text-decoration: none; }
              a:hover { text-decoration:underline; }
              a:visited { color:#004aa0; text-decoration:none; }
              /* Increase bottom spacing to code blocks (default: 10px) and tables (default: 3px) */
              div.CodeBlock { margin-bottom: 24px !important; }
              table { margin-bottom: 16px !important; margin-left: 36px !important; }
              /* Increase top and bottom margins for image containers */
              div.figureElement { margin-top: 8px !important; margin-bottom: 16px !important}
              /* reduce top and bottom padding of main content for header and footer */
              body .rtcContent {
                padding-top: 6px !important;
                padding-bottom: 6px !important;
              }
              /* Center header nav items */
              nav {
                margin-top: 24px !important;
                display: flex;
                justify-content: center;
                align-items: baseline;
                gap: 1em;
              }
              nav a {
                display: inline-flex;
                align-items: center;
                gap: 6px;
              }
              nav span.nav-current {
                font-weight: bold;
                color: #333333;
                cursor: default;
              }
              /* Center footer items */
              footer {
                margin-bottom: 50px;
                display: flex;
                justify-content: center;
                align-items; center;
                gap: 1em;
              }
              /* ## End */
            """)
        else: # for plain m-files
            soup.style.append("""
              /* Adjust font-size and line-height (default is proportional 140%) */
              body .content {
                overflow: auto;
                font-size: 14px;
                line-height: 1.3;
              }
              body .content pre, body .content code {
                font-size: 15px;
                line-height: 1.3;
              }
              /* Center nav items and increase font size for header */
              nav {
                font-size: 14px !important;
                padding-top: 24px;
                margin-bottom: 6px;
                display: flex;
                justify-content: center;
                align-items: baseline;
                gap: 1em;
              }
              nav a {
                isplay: inline-flex;
                align-items: center;
                gap: 6px;
              }
              nav span.nav-current {
                font-weight: bold;
                color: #333333;
                cursor: default;
              }
            """)

        # Write out
        with open(source, 'w') as file:
            file.write(str(soup))

        print('done.')

if __name__ == "__main__":
    import argparse
    p = argparse.ArgumentParser()
    p.add_argument('livescripts', nargs = '+', default = 'Main'.split())
    p.add_argument('-p', '--plain-mfiles', nargs = '*', default = 'syn_sin syn_cos hamwin triwin'.split())
    args = p.parse_args()
    main(args.livescripts, args.plain_mfiles)
