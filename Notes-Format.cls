%% Notes-Format.cls
%% Copyright 2025 Eric Fan
%
% This work may be distributed and/or modified under the
% conditions of the LaTeX Project Public License, either version 1.3
% of this license or (at your option) any later version.
% The latest version of this license is in
%   https://www.latex-project.org/lppl.txt
% and version 1.3c or later is part of all distributions of LaTeX
% version 2008 or later.
%
% This work has the LPPL maintenance status `maintained'.
% 
% The Current Maintainer of this work is Eric Fan
%
% This work consists of the file Notes-Format.cls.

\NeedsTeXFormat{LaTeX2e}

\ProvidesClass{Notes-Format}

\newif\if@savetrees

\DeclareOption{savetrees}{\@savetreestrue}

\ProcessOptions\relax

\LoadClass[12pt]{report}

\if@savetrees
	\AtBeginDocument{
		\usepackage[extreme]{savetrees}
	}
\fi

%%%%%%%%%% ENCODING AND FONTS %%%%%%%%%%
\RequirePackage[T1]{fontenc}
\RequirePackage[utf8]{inputenc}
\RequirePackage[american]{babel}

\RequirePackage{newtxtext}
% \RequirePackage[default]{sourcesanspro}

%%%%%%%%%% GENERAL %%%%%%%%%%
\RequirePackage{graphicx}
\RequirePackage{amsmath}
\RequirePackage{multicol}
\RequirePackage{lipsum}
\RequirePackage{enumitem}
\RequirePackage{tabu}
\RequirePackage{booktabs}

%%%%%%%%%% QUOTES %%%%%%%%%%
\RequirePackage{csquotes}
\MakeOuterQuote{"}

%%%%%%%%%% PAGE SETUP %%%%%%%%%%
\RequirePackage[top=1.5in, bottom=1.5in, left=1in, right=1.5in]{geometry}

\RequirePackage{fancyhdr}
\pagestyle{fancy}
\fancyhf{}
\fancyhead[l]{\leftmark}
\fancyfoot[c]{\thepage}
\setlength{\headheight}{27.1pt}
\renewcommand{\chaptermark}[1]{\markboth{\MakeUppercase{#1}}{}}

\setlength{\parindent}{0em}
\setlength{\parskip}{0.5em}
% \setlength{\skip\footins}{1em}

%%%%%%%%%% TITLE AND SECTION FORMATTING %%%%%%%%%%
\RequirePackage[xcolor]{mdframed}
\definecolor{lightbrown}{HTML}{F2EFE9}
\mdfdefinestyle{mystyle}{innertopmargin=1cm, innerbottommargin=1cm, linewidth=1pt, leftline=false, rightline=false, backgroundcolor=lightbrown}

\mdfdefinestyle{learningobjectives}{frametitle={Learning Objectives},frametitlebackgroundcolor=blue!20!white}
\mdfdefinestyle{discussionquestions}{frametitle={Discussion Questions},frametitlebackgroundcolor=red!20!white}
\mdfdefinestyle{mdtitle}{frametitlebackgroundcolor=lightbrown}
\mdfdefinestyle{mdquote}{topline=false,rightline=false,bottomline=false,linewidth=5pt,linecolor=lightbrown,leftmargin=2em,rightmargin=2em,skipabove=0em,skipbelow=0em}

\RequirePackage{titlesec}
\titleformat{\chapter}{\Large\bfseries}{}{0em}{}[\vspace{2pt}{\titlerule[0.6pt]}\vspace{2pt}]
\titlespacing{\chapter}{0pt}{0pt}{0.5em}
\titleformat{\section}{\normalsize\bfseries}{\thesection}{0.5em}{}
\titlespacing{\section}{0pt}{0pt}{0.5em}
\titleformat{\subsection}{\normalsize}{\thesubsection}{0.5em}{}
\titlespacing{\subsection}{0pt}{0pt}{0.5em}
\titleformat{\subsubsection}{\normalsize\normalfont}{}{}{}
\titlespacing{\subsubsection}{0pt}{0pt}{0.5em}

% \RequirePackage{titletoc}
% \titlecontents{chapter}[1em]{\normalfont\bfseries}{\contentslabel{1em}}{}{\titlerule*[0.5em]{.}\contentspage}
% \titlecontents{section}[2em]{\normalfont}{}{}{\titlerule*[0.5em]{.}\contentspage}
% \titlecontents{subsection}[3em]{\normalfont}{}{}{\titlerule*[0.5em]{.}\contentspage}
% % \titlecontents{subsubsection}[1.5em]{\normalfont}{}{}{\titlerule*[1em]{.}\contentspage}
% \titlecontents{figure}[0in]{\normalfont}{}{}{\titlerule*[1em]{.}\contentspage}
% \titlecontents{table}[0in]{\normalfont}{}{}{\titlerule*[1em]{.}\contentspage}

%%%%%%%%%% REFERENCES %%%%%%%%%%
\RequirePackage[backend=biber]{biblatex}

%%%%%%%%%% FOOTNOTES %%%%%%%%%%
\RequirePackage[symbol,perpage,bottom]{footmisc}

%%%%%%%%%% LINKS %%%%%%%%%%
\RequirePackage{hyperref}
\hypersetup{
	colorlinks   = true,    % Colors links instead of ugly boxes
	urlcolor     = black,    % Color for external hyperlinks
	linkcolor    = black,    % Color of internal links
	citecolor    = black      % Color of citations
}

%%%%%%%%%% INTERNAL REFERENCES %%%%%%%%%%
\usepackage{cleveref}

%%%%%%%%%% TYPOGRAPHY %%%%%%%%%%
\RequirePackage{microtype}

%%%%%%%%%% CUSTOM COMMANDS %%%%%%%%%%
\newcommand{\marginnote}[1]{\marginpar{\raggedright{#1}}}

%%%%%%%%%% CUSTOM ENVIRONMENTS %%%%%%%%%%
\renewenvironment{quote}{\begin{mdframed}[style=mdquote]}{\end{mdframed}}

%%%%%%%%%% COVER PAGE %%%%%%%%%%
\newcommand{\term}[1]{\def\@term{#1}}
\newcommand{\instructor}[1]{\def\@instructor{#1}}
\newcommand{\institution}[1]{\def\@institution{#1}}

\newcommand{\@checkfield}[3]{%
	\@ifundefined{#1}{%
		\ClassError{Notes-Format}%
		{#2 is missing}%
		{Add \string#3 to your document preamble.}%
		#3% apply fallback so compilation can continue if user presses 'i' to ignore
	}{}%
}

\newcommand{\settitlepage}{%
	\@checkfield{@institution}{Institution}{\institution{institution name}}%
	\@checkfield{@term}{Term}{\course{term name}}%
	\newgeometry{margin=1in}
	\begin{titlepage}
		\vspace*{5em}
		\begin{mdframed}[style=mystyle]
			\centering
			{\Huge\textbf{\@title}}

			\vspace{1.5em}

			{\large{\@institution}}

			\vspace{1em}

			{\large{\@term}}

			\vspace{1em}

			{\large{\@author}}
		\end{mdframed}
	\end{titlepage}

	\tableofcontents
	\restoregeometry
}
