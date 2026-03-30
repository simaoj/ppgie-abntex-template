% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%	CLASSE ppgie.cls 
%  -----------------
%
%	Neste arquivo você pode customizar as configurações da classe que governam
%	toda a formatação do documento.
%
%	Creditos
%   --------
%
%		Autores:	Augusto Bopsin Borges (augusto.borges@ufrgs.br)
%					Rodrigo Escolante Pereira (rodrigoescolante@gmail.com)
%					Felipe Pinto da Motta Quevedo (00152604@ufrgs.br)
%                   José Pedro Schardosim Simão (josepedrosimao@gmail.com)
%	
%
% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%	Pacotes utilizandos na classe ppgie.cls
%	---------------------------------------
%
%		abntex2cite [alf,abnt-emphasize=bf, abnt-repeated-author-omit=yes]
%		amssymb,amsmath,amsfonts,textcomp,bm
%		array
%		backref [brazilian,hyperpageref]
%		booktabs
%		caption [brazilian,hyperpageref]
%		color
%		etoolbox
%		fontenc [T1]
%		footnote
%		graphicx
%		ifthen
%		indentfirst
%		inputenc [utf8]
%		lipsum
%		longtable
%		lscape
%		mathptmx
%		microtype
%		pdfpages
%		times
%		tocloft
%		xstring
%		xurl
%
%		Para informações sobre os pacotes:
%		https://www.ctan.org/
%	
% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%	Opções da classe ppgie.cls
%	--------------------------
%
%		Essa classe utiliza como base a classe abnTex2.cls v-1.9.7 laurocesar
% 		Copyright 2012-2018 by abnTeX2 group at https://www.abntex.net.br/ 
%		
%		Por padrao a classe ppgie.cls esta configurada para tese, dissertações e
% 		qualificações com folha A4, tamanho de fonte 12pt e configuracao de impressao
%		em apenas um lado da folha. Ao usuário, porém, estao disponiveis algumas 
%		opções deconfiguração:
%
%		TIPO DE DOCUMENTO
%			doutorado 	: opção para tese de doutorado
%			qdoutorado 	: opção para qualificação de doutorado
%
%		LINHA DE PESQUISA
%           ava : Ambientes Informatizados e Ensino a Distância
%           ect : Paradigmas para a Pesquisa sobre o Ensino Científico e Tecnológico 
%           ied : Interfaces Digitais em Educação, Arte, Linguagem e Cognição
%
%		IDIOMA
%			pt			: português
%			en			: inglês
%			sp			: espanhol
%
%		Preencha o arquivo dados.tex com os teus dados.
%
% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%	
%
% 	Definição da classe ppgie
%	--------------------------
%
%  
% Selecionando a versão LaTex para a classe de trabalho
\NeedsTeXFormat{LaTeX2e}
%
% Identificando essa classe e dando informações
\ProvidesClass{ppgie}[2024/03/25 v1.0 Modelo PPGIE/UFRGS baseado em abnTeX2]
%
% Declarando opções da classe
\DeclareOption{doutorado}{\newcommand{\vardoctype}{0}}
\DeclareOption{qdoutorado}{\newcommand{\vardoctype}{2}}
\DeclareOption{ava}{\newcommand{\varlinha}{0}}
\DeclareOption{ect}{\newcommand{\varlinha}{1}}
\DeclareOption{ied}{\newcommand{\varlinha}{2}}
\DeclareOption{pt}{\newcommand{\varlingua}{0}}
\DeclareOption{sp}{\newcommand{\varlingua}{1}}
\DeclareOption{en}{\newcommand{\varlingua}{2}}

%
% Permite utilizar apenas as opções declaradas acima
%\DeclareOption*{\OptionNotUsed}
%
% Repassa todos os parametros a classe abntex2,
\DeclareOption*{%
	\PassOptionsToClass{\CurrentOption}{abntex2}%
}
%
% Processando as opções da classe
\ProcessOptions\relax
%
% Carregando algumas opções da classe abntex2
\LoadClass[
	a4paper,						% tamanho do papel
	12pt,							% tamanho da fonte
	openright,						% capítulos começam na página à direita 
	oneside,						% impressão em apenas um lado da folha
	sumario = tradicional,			% opção de sumário
	chapter=TITLE,					% títulos de capítulos em letras maiúsculas
	section=Title,					% títulos de seções em letras maiúsculas
	%english,						% idioma adicional para hifenização
	%french,						% idioma adicional para hifenização
	%spanish,						% idioma adicional para hifenização
	brazil							% o último idioma é o principal do documento
]{abntex2}
% 
% Verifica se o \vardoctype foi definido
\@ifundefined{vardoctype}
{\ClassError{ppgie}
	{Faltou a opção de classe referente ao tipo de documento: doutorado, mestrado, qdoutorado e qmestrado}{}}
{}
% 

% Garante comandos de títulos de listas mesmo em caso de reconfiguração de idioma
\providecommand{\txtlisttablename}{\renewcommand{\listtablename}{Lista de tabelas}}
\providecommand{\txtlistfigurename}{\renewcommand{\listfigurename}{Lista de Figuras}}


% Verifica se o \varlinha foi definido
\@ifundefined{varlinha}
{\ClassError{ppgie}
	{Faltou a opção de classe referente a linha de pesquisa: ava, ect ou ied}{}}
{}
% 

% Verifica se o \varlingua foi definido
\@ifundefined{varlingua}
{\ClassError{ppgie}
	{Faltou a opção de classe referente a língua: pt, sp ou en}{}}
{}
%
% Carregando pacotes para a classe utilizar (https://www.ctan.org/)
%\RequirePackage[brazilian,hyperpageref]{backref}									% faz hiper-referencias da bibliografia
\RequirePackage{mathptmx}
\RequirePackage{setspace}
\RequirePackage[utf8]{inputenc}
\RequirePackage[T1]{fontenc}
\RequirePackage[portuguese]{babel}
\RequirePackage[style=abnt,
	backref=true,
	backend=biber,
	citecounter=true,
	backrefstyle=three,
	url=true,
	maxbibnames=99,
	mincitenames=1,
	maxcitenames=2,
	backref=true,
	hyperref=true,
	giveninits=true,
	uniquename=false,
	uniquelist=false,
	]{biblatex}
\DeclareFieldFormat{url}{\bibstring{urlfrom}\addcolon\addspace\url{#1}}
\DefineBibliographyStrings{brazil}{%
  sineloco     = {\mkbibemph{s\adddot l\adddot}},
  sinenomine   = {\mkbibemph{s\adddot n\adddot}},
}
\let\UpperOrSCCite\NormalOrSCCite
\RequirePackage{amssymb,amsmath,amsfonts,textcomp,bm}								% recursos para matemática
\RequirePackage{array}				% elementos extras para formatação de tabelas
\RequirePackage{booktabs}			% melhora a qualidade das tabelas com comandos extras
\RequirePackage[skip=1pt]{caption}	% personalização de legenda em ambientes flutuantes
\RequirePackage{color}			    % controle das cores
\RequirePackage{etoolbox}			% pacotes para comandos de listas
\RequirePackage{footnote}			% lidar com notas de rodapé em diversas situações
\RequirePackage{graphicx}		    % inclusão de gráficos
\RequirePackage{ifthen}				% funções de programação
\RequirePackage{indentfirst}	  	% indenta o primeiro parágrafo de cada seção
\RequirePackage{lipsum}				% para geração de dummy text
\RequirePackage{longtable}			% para criar tabelas maiores que uma página
\RequirePackage{lscape}				% para fazer tabelas e figuras como landscape
\RequirePackage{mathptmx}         	% times Roman como fonte padrão de equações
\RequirePackage{microtype} 		  	% para melhorias de justificação
\RequirePackage{pdfpages}			% permite incluir documentos PDF em LaTex	
\RequirePackage{times}		  	   	% times Roman como fonte padrão text
\RequirePackage{tocloft}			% controla tipografia de listas de figuras e tabelas
\RequirePackage{xstring}			% funções de comparação de string
\RequirePackage{xurl}				% permite quebrar a linha em urls
\RequirePackage[a4paper,left=3cm,top=3cm,right=2cm,bottom=2cm,textheight=29.2cm]{geometry}
\RequirePackage{times}
\RequirePackage{titlesec}
\RequirePackage{multirow}
\RequirePackage{float}
\RequirePackage{tikz}
\usetikzlibrary{arrows.meta, positioning}
\RequirePackage{makecell}
\RequirePackage{subcaption}
\RequirePackage{multirow} % Necessário para mesclar linhas
\RequirePackage{booktabs} % Para um layout de tabela melhor
\RequirePackage{tabularx}
\RequirePackage{caption}
\RequirePackage{floatrow}
\RequirePackage{xurl}
\RequirePackage{pgf-umlsd}
\usetikzlibrary{shapes,arrows,positioning,automata}
\RequirePackage{svg}
\RequirePackage{bibcop}
\RequirePackage{tabularray}
\UseTblrLibrary{booktabs}

% Paginação: conta desde a 1ª página, mas só mostra a partir do 1º capítulo
\RequirePackage{fancyhdr}

% Estilo com APENAS o número no canto superior direito (10pt)
\fancypagestyle{ppgie}{%
  \fancyhf{}%
  \fancyhead[R]{\fontsize{10}{12}\selectfont\thepage}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}%
}

% Pré-texto: sem cabeçalho/rodapé (e sem "AGRADECIMENTOS" etc.)
\AtBeginDocument{%
  \pagenumbering{arabic}%
  \setcounter{page}{1}%
  \pagestyle{empty}%
  \aliaspagestyle{chapter}{empty}%
  \aliaspagestyle{plain}{empty}% 
  \let\ps@plain\ps@empty
}

% Quando o primeiro capítulo iniciar: ativa a exibição do número
\newif\ifppgieshownumbers
\ppgieshownumbersfalse

\pretocmd{\chapter}{%
  \ifppgieshownumbers\else
    \ppgieshownumberstrue
    \pagestyle{ppgie}%
    \aliaspagestyle{chapter}{ppgie}%
	\aliaspagestyle{plain}{ppgie}%
  \fi
}{}{}

%\RequirePackage[alf,abnt-emphasize=bf,abnt-repeated-author-omit=yes]{abntex2cite}

%
%
% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
% 	Organização de pastas
%	---------------------
%
\graphicspath{{./fig/}}				% pasta que contem as figuras
\newcommand{\pathpre}{./pre/}		% pasta que contém elementos pre-textuais									 
%
% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
% 	Configurações de aparência do PDF final
%	---------------------------------------
%
% alterando o aspecto da cor azul
\definecolor{blue}{RGB}{41,5,195}
%
% informações do PDF
\makeatletter
\hypersetup{
	%pagebackref=true,
	pdftitle={\@title},
	pdfauthor={\@author},
	pdfsubject={\imprimirpreambulo},
	pdfcreator={LaTeX with abnTeX2},
	pdfkeywords={abnt}{latex}{abntex}{abntex2}{trabalho acadêmico},
	colorlinks=true,       		% false: boxed links; true: colored links
	linkcolor=black,       		% color of internal links
	citecolor=black,     		% color of links to bibliography
	filecolor=black,     		% color of file links
	urlcolor=black,
	bookmarksdepth=4
}
\urlstyle{same}
\makeatother
%
% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
% 	Comandos para definição de fontes e tamanhos
%	--------------------------------------------
%
% Número de níveis do sumário
\settocdepth{subsubsection}
%
% Espaçamento itens do sumário
\setlength{\cftbeforesubsectionskip}{4pt}
\setlength{\cftbeforesectionskip}{4pt}
\setlength{\cftbeforesubsubsectionskip}{4pt}
\setlength{\cftbeforechapterskip}{4pt}
%
%
% Identação do sumário
\cftsetindents{chapter}{0em}{\cftchapternumwidth+0.5em}
\cftsetindents{section}{\cftchapternumwidth}{\cftsectionnumwidth+0.5em}
\cftsetindents{subsection}{\cftchapternumwidth+\cftsectionnumwidth}{\cftsubsectionnumwidth+0.5em}
\cftsetindents{subsubsection}{\cftchapternumwidth+\cftsectionnumwidth+\cftsubsectionnumwidth}{\cftsubsubsectionnumwidth+0.25em}
%
% Ajusta o separatores do sumário
\renewcommand{\cftdotsep}{1.5}
%
% Inclui separadores nas entradas do apêndice e anexos no sumário
\renewcommand{\cftpartdotsep}{\cftdotsep}
%
% Deixa o tamanho do número da página dos anexos e apêndices iguais às outras entradas
\renewcommand{\cftpartpagefont}{\normalsize}
%
% Fontes dos itens no sumário
\renewcommand{\cftchapterfont}{\normalfont \bfseries}
\renewcommand{\cftsectionfont}{ \normalfont \bfseries}
\renewcommand{\cftsubsectionfont}{\normalfont}
\renewcommand{\cftsubsubsectionfont}{\normalfont}

% Citações de acordo com a NBR 10520:2023
% Norma NBR10.520/2023 - Sobrenomes em minúsculas
%\renewcommand*{\mkbibnamefamily}[1]{#1}%

%
%
% Título dos Capítulos em caixa alta no sumário
\makeatletter
\settocpreprocessor{part}{%
	\let\tempf@rtoc\f@rtoc%
	\def\f@rtoc{%
		\texorpdfstring{\MakeTextUppercase{%
				\tempf@rtoc}%
		}{\tempf@rtoc}%
	}% 
}
\settocpreprocessor{chapter}{%
	\let\tempf@rtoc\f@rtoc% 
	\def\f@rtoc{%
		\texorpdfstring{\MakeTextUppercase{%
				\tempf@rtoc}%
		}{\tempf@rtoc}%
	}% 
}
\makeatother

%
% Estilos alínea e subalíneas ppgie
\setlist[alineas,1]{label={\alph*)},topsep=6pt, itemsep=6pt,leftmargin=\parindent+2cm}%
%
%
% Lista de figuras e tabelas com número do capítulo
%\counterwithin{figure}{chapter}
%\counterwithin{table}{chapter}

%Melhora o espaçamento da numeração na lista de figuras e tabelas
\setlength{\cftfigurenumwidth}{3em}
\setlength{\cfttablenumwidth}{3em}

%
% Redefine fonte e tamanho dos títulos de Capítulos e Seções
\renewcommand{\ABNTEXchapterfont}{\fontfamily{ptm}\selectfont}
\renewcommand{\ABNTEXchapterfontsize}{\normalfont\bfseries}
\renewcommand{\ABNTEXsectionfont}{\fontfamily{ptm}\selectfont}
\renewcommand{\ABNTEXsectionfontsize}{\normalfont}
\titleformat{\section}{\normalfont\fontsize{12}{12}\bfseries}{\thesection}{1em}{}
\titleformat{\subsection}{\normalfont\fontsize{12}{12}}{\thesubsection}{1em}{}
\titleformat{\subsubsection}{\normalfont\fontsize{12}{12}\itshape}{\thesubsubsection}{1em}{}
\titlespacing\chapter{0pt}{0}{0}

%

% Espaçamento listas de figuras e tabelas
\setlength\cftbeforefigureskip{12pt}
\setlength\cftbeforetableskip{12pt}
%
% Outras formatações
\setlength{\parindent}{2cm}			% tamanho da identação
\setlength{\parskip}{3pt} 	% espaçamento entre parágrafos
\captionsetup{width=0.75\textwidth} % padroniza largura da legenda das figuras e tabelas
%
% Retira espaço obsoleto entre as frases
\frenchspacing
%
%
% Configura o estilo da página dos elementos póstextuais 
\newcommand{\postextualconfig}{%
	\postextual
	\txtbib			% define titulo da bibliografia
	\nobibintoc		% elimina referencia minuscula no sumario
	\tituloreferencias
}
%
% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
% 	Possibilita criação de Quadros e Lista de quadros
%	------------------------------------------------
% 	Ver https://github.com/abntex/abntex2/issues/176
%
\newcommand{\quadroname}{Quadro}
\newcommand{\listofquadrosname}{Lista de Quadros}
\newfloat{quadro}{H}{loq}
\floatname{quadro}{Quadro}  % Define the name of the float
\newlistof{listofquadros}{loq}{\listofquadrosname}
\newlistentry{quadro}{loq}{0}
\setlength{\cftbeforequadroskip}{12pt}	%define espaçamento entre itens da lista de quadros
\captionsetup[quadro]{name=Quadro}

%
% configurações para atender às regras da ABNT
\setfloatadjustment{quadro}{\centering}
\counterwithout{quadro}{chapter}
\renewcommand{\cftquadroname}{\quadroname\space}
\renewcommand*{\cftquadroaftersnum}{\hfill--\hfill}
\setfloatlocations{quadro}{H}
%\counterwithin{quadro}{chapter}
\setlength{\cftquadronumwidth}{3em}
\makesavenoteenv{tabular}

%
%
% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
% 	Macros para inserir as variáveis de dados do usuário
%	----------------------------------------------------
%
% Coleta a data completa do trabalho
\newcommand{\qualdatacompleta}[1]{\def\datacompleta{#1}}
\newcommand{\quaispalavraschave}[1]{\def\varpalavraschaves{#1}}
\newcommand{\quaiskeywords}[1]{\def\varkeywords{#1}}
\newcommand{\quaispalabrasclave}[1]{\def\varpalabrasclave{#1}}
%
% Coleta dados do autor
\newcommand{\qualcitarautor}[1]{\def\citarautor{#1}}
\newcommand{\qualemailautor}[1]{\def\emailautor{#1}}
%
% Coleta dados do orientador
\newcommand{\qualtitorientador}[1]{\def\titorientador{#1}}
\newcommand{\qualgeneroorientador}[1]{\uppercase{\def\generoorientador{#1}}}
%
% Coleta dados do coorientador
\newcommand{\temcoorientador}[1]{\uppercase{\def\possuicoorientador{#1}}}
\newcommand{\qualtitcoorientador}[1]{\def\titcoorientador{#1}}
\newcommand{\qualgenerocoorientador}[1]{\uppercase{\def\generocoorientador{#1}}}
%
% Coleta dados do coordenador do curso
\newcommand{\qualcoordenador}[1]{\def\coordenador{#1}}
\newcommand{\qualtitcoordenador}[1]{\def\titcoordenador{#1}}
\newcommand{\qualgenerocoordenador}[1]{\uppercase{\def\generocoordenador{#1}}}
%
% Coleta quantidade de membros da banca
\newcommand{\quantosmembrosbanca}[1]{\def\membrosbanca{#1}}
%
% Criando macros para criar, adicionar e pegar membros da banca em uma lista
\newcounter{cnt}
\newcommand\textlist{}
\newcommand\settext[2]{\csdef{text#1}{#2}}
\newcommand\addtext[1]{\stepcounter{cnt}\csdef{text\thecnt}{#1}}
\newcommand\gettext[1]{\csuse{text#1}}
%
%
% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
% 	Macros para fazer a tradução
%	----------------------------
%
% Definindo siglas da instituição
\newcommand{\abrevinstituicao}{UFRGS}
\newcommand{\abrevppg}{PPGIE}
%
%
% Verifica qual a lingua utilizada
% Verifica qual a lingua utilizada
\ifnum\varlingua=0
    % Seleciona a lingua
    \selectlanguage{brazil}
    % Edita as opções do autoref
    \def\chapterautorefname{Capítulo}
    \def\sectionautorefname{Seção}
    \def\subsectionautorefname{Subseção}
    \def\subsubsectionautorefname{Subsubseção}
    \def\figureautorefname{Figura}
    \def\tableautorefname{Tabela}
    \def\quadroautorefname{Quadro}
    \def\pageautorefname{Página}
    \def\equationautorefname{Equação}
    % Muda os labels das figuras e tabelas para o idioma escolhido
    \addto\captionsbrazil{\renewcommand{\figurename}{Figura}}
    \addto\captionsbrazil{\renewcommand{\tablename}{Tabela}}
    % Dados da instituição
    \instituicao{Universidade Federal do Rio Grande do Sul}
    \newcommand{\escola}{Centro Interdisciplinar de Novas Tecnologias na Educação}
    \newcommand{\ppg}{Programa de Pós-Graduação em Informática na Educação}
    \preambulo{\imprimirtipotrabalho~apresentada ao \ppg~da \imprimirinstituicao~como parte dos requisitos para obtenção do título de \tituloobtido}
    % Titulo dos agradecimentos, lista de abreviaturas e siglas, lista de simbolos
    \renewcommand{\agradecimentosname}{Agradecimentos}
    \renewcommand{\listadesiglasname}{Lista de Abreviaturas e Siglas}
    \renewcommand{\listadesimbolosname}{Lista de Símbolos}
    % Titulo do sumário
    \addto\captionsbrazil{\renewcommand{\contentsname}{Sumário}}
    % Titulo da bibliografia
    \newcommand{\txtbib}{
        \addto\captionsbrazil{\renewcommand{\bibname}{REFERÊNCIAS}}
        \addcontentsline{toc}{chapter}{REFERÊNCIAS}}
    % Titulo dos apendices e anexos
    \newcommand{\txtanexos}{
        \renewcommand{\appendixtocname}{ANEXOS}
        \renewcommand{\anexoname}{ANEXO}
        \renewcommand{\anexosname}{ANEXOS}}
    \newcommand{\txtapendices}{
        \renewcommand{\appendixtocname}{APÊNDICES}
        \renewcommand{\apendicename}{APÊNDICE}
        \renewcommand{\apendicesname}{APÊNDICES}}
    % Tradução folha de rosto
    \newcommand{\txtorientador}{\IfStrEq{\generoorientador}{F}{Orientadora}{Orientador}}
    \newcommand{\txtcoorientador}{\IfStrEq{\generocoorientador}{F}{Coorientadora}{Coorientador}}
	\newcommand{\txtcoordenadordo}{\IfStrEq{\generocoordenador}{F}{Coordenadora do}{Coordenador do}}
	\newcommand{\txtbancaexaminadora}{Banca Examinadora}
	\newcommand{\txttextofolhaderosto}{
		\OnehalfSpacing{Esta \MakeTextLowercase{\imprimirtipotrabalho} foi julgada adequada para a obtenção do título de \MakeUppercase{\tituloobtido}, na linha de pesquisa \linhadepesquisa, e aprovada em sua forma final pelo professor orientador e pelo \ppg~da \imprimirinstituicao.}}
	\newcommand{\txttextofolhaderostoquali}{
		\OnehalfSpacing{Texto apresentado como requisito de \MakeTextLowercase{\imprimirtipotrabalho} na linha de pesquisa de \linhadepesquisa~do \ppg~da \imprimirinstituicao.}}
	%
	% Documento, curso e título
	\ifnum\vardoctype=0
		\tipotrabalho{Tese de Doutorado}
		\newcommand{\tipotrabalhocurto}{Tese}
		\newcommand{\cursorealizado}{Doutorado em Informática na Educação}
		\newcommand{\tituloobtido}{Doutor em Informática na Educação}
	\else \ifnum\vardoctype=2
			\tipotrabalho{Projeto de Tese de Doutorado}
			\newcommand{\tipotrabalhocurto}{Qualificação}
			\newcommand{\cursorealizado}{Doutorado em Informática na Educação}
			\newcommand{\tituloobtido}{Doutor em Informática na Educação}
		\fi \fi
%
% Definindo a linha de pesquisa

\ifnum\varlinha=0
	\newcommand{\linhadepesquisa}{Ambientes Informatizados e Ensino a Distância}
\else \ifnum\varlinha=1
		\newcommand{\linhadepesquisa}{Paradigmas para a Pesquisa sobre o Ensino Científico e Tecnológico}
	\else \ifnum\varlinha=2
			\newcommand{\linhadepesquisa}{Interfaces Digitais em Educação, Arte, Linguagem e Cognição}
		\fi \fi
	%
	% Nome dos quatros e titulo da lista dos quadros
	\renewcommand{\quadroname}{\MakeUppercase{Quadro}}
	\renewcommand{\listofquadrosname}{Lista de Quadros}
	%
	% Titulo da lista de tabelas
	\newcommand{\txtlisttablename}{
		\renewcommand{\listtablename}{Lista de tabelas}}
	%
	% Titulo da lista de figuras
	\newcommand{\txtlistfigurename}{
		\renewcommand{\listfigurename}{Lista de Figuras}}
	%
	% Texto do pacote backref

	% Usado sem a opção hyperpageref de backref
	\renewcommand{\backrefpagesname}{Citado na(s) página(s):~}
	% Texto padrão antes do número das páginas
	\renewcommand{\backref}{}
	% Define os textos da citação
	\renewcommand*{\backrefalt}[4]{
		\ifcase #1 %
			Nenhuma citação no texto.%
		\or
			Citado na página #2.%
		\else
			Citado #1 vezes nas páginas #2.%
		\fi}%
	%	
	%
\fi
\else \ifnum\varlingua=1
		%
		% Seleciona a lingua
		\selectlanguage{spanish}
		%
		%
		% Edita as opções do autoref
		\def\chapterautorefname{Capítulo}
		\def\sectionautorefname{Sección}
		\def\subsectionautorefname{Subsección}
		\def\subsubsectionautorefname{Subsubsección}
		\def\figureautorefname{Figura}
		\def\tableautorefname{Tabla}
		\def\quadroautorefname{Cuadro}
		\def\pageautorefname{Página}
		\def\equationautorefname{Ecuación}
		%	
		% Muda os labels das figuras e tabelas para o idioma escolhido
		\addto\captionsbrazil{\renewcommand{\figurename}{Figura}}
		\addto\captionsbrazil{\renewcommand{\tablename}{Tabla}}
		% Dados da instituição
		\instituicao{Universidad Federal de Rio Grande do Sul}
		\newcommand{\escola}{Centro Interdisciplinario de Nuevas Tecnologías en Educación}
		\newcommand{\ppg}{Programa de Posgrado en Informática en la Educación}
		\preambulo{\imprimirtipotrabalho~presentado al \ppg~da \imprimirinstituicao~como parte de los requisitos para obtener el título de \tituloobtido.}
		%
		% Titulo dos agradecimentos, lista de abreviaturas e siglas, lista de simbolos
		\renewcommand{\agradecimentosname}{Agradecimientos}
		\renewcommand{\listadesiglasname}{Lista de Abreviaturas y Acrónimos}
		\renewcommand{\listadesimbolosname}{Lista de Símbolos}
		%
		% Titulo do sumário
		\addto\captionsbrazil{\renewcommand{\contentsname}{Sumário}}
		%
		% Titulo da bibliografia
		\newcommand{\txtbib}{
			\def\refname{REFERENCIAS}
			\addcontentsline{toc}{chapter}{REFERENCIAS}}
		%
		% Titulo dos apendices e anexos
		\newcommand{\txtanexos}{
			\renewcommand{\appendixtocname}{ANEXOS}
			\renewcommand{\anexoname}{ANEXO}
			\renewcommand{\anexosname}{ANEXOS}}
		\newcommand{\txtapendices}{
			\renewcommand{\appendixtocname}{APÉNDICES}
			\renewcommand{\apendicename}{APÉNDICE}
			\renewcommand{\apendicesname}{APÉNDICES}}
		% Tradução folha de rosto
		\newcommand{\txtorientador}{\IfStrEq{\generoorientador}{F}{Orientadora}{Orientador}}
		\newcommand{\txtcoorientador}{\IfStrEq{\generocoorientador}{F}{Coorientadora}{Coorientador}}
		\newcommand{\txtcoordenadordo}{\IfStrEq{\generocoordenador}{F}{Coordenadora de}{Coordenador de}}
		\newcommand{\txtbancaexaminadora}{Junta Examinadora}
		\newcommand{\txttextofolhaderosto}{
			\OnehalfSpacing{Esta \MakeTextLowercase{\imprimirtipotrabalho} fue considerada adecuada para obtener el título de \MakeUppercase{\tituloobtido}, en el área de concentración de \linhadepesquisa, y aprobada en su forma final por el profesor orientador y el \ppg~de la \imprimirinstituicao.}}
		\newcommand{\txttextofolhaderostoquali}{
			\OnehalfSpacing{Texto apresentado como requisito de \MakeTextLowercase{\imprimirtipotrabalho} en el línea de investigación de \linhadepesquisa~del \ppg~de la \imprimirinstituicao.}}
		%
		% Documento, curso e título
		\ifnum\vardoctype=0
			\tipotrabalho{Tesis de doctorado}
			\newcommand{\tipotrabalhocurto}{Tesis}
			\newcommand{\cursorealizado}{Doctorado en Informática en la Educación}
			\newcommand{\tituloobtido}{Doctor en Informática en la Educación}
		\else \ifnum\vardoctype=2
				\tipotrabalho{Proyecto de tesis doctoral}
				\newcommand{\tipotrabalhocurto}{Calificación}
				\newcommand{\cursorealizado}{Doctorado en Informática en la Educación}
				\newcommand{\tituloobtido}{Doctor en Informática en la Educación}
			\fi \fi
%
% Definindo a linha de pesquisa
\ifnum\varlinha=0
	\renewcommand{\linhadepesquisa}{Entornos Informatizados y Educación a Distancia}
\else \ifnum\varlinha=1
		\newcommand{\linhadepesquisa}{Paradigmas para la Investigación en Educación Científica y Tecnológica}
	\else \ifnum\varlinha=2
			\newcommand{\linhadepesquisa}{Interfaces Digitales en Educación, Arte, Lenguaje y Cognición}
		\fi \fi
	%
	% Nome dos quatros e titulo da lista dos quadros
	\renewcommand{\quadroname}{\MakeUppercase{Cuadro}}
	\renewcommand{\listofquadrosname}{Lista de Cuadros}
	%
	% Titulo da lista de tabelas
	\newcommand{\txtlisttablename}{
		\renewcommand{\listtablename}{Lista de Tablas}}
	%
	% Titulo da lista de figuras
	\newcommand{\txtlistfigurename}{
		\renewcommand{\listfigurename}{Lista de Figuras}}
	%
	% Texto do pacote backref
	% Usado sem a opção hyperpageref de backref
	\renewcommand{\backrefpagesname}{Citado en la(s) página(s):~}
	% Texto padrão antes do número das páginas
	\renewcommand{\backref}{}
	% Define os textos da citação
	\renewcommand*{\backrefalt}[4]{
		\ifcase #1 %
			Sin cita en el texto.%
		\or
			Citado en la página #2.%
		\else
			Citado #1 veces en las páginas #2.%
		\fi}%
\fi
\else \ifnum\varlingua=2
		%
		% Seleciona a lingua
		\selectlanguage{english}
		%
		% Edita as opções do autoref
		\def\chapterautorefname{Chapter}
		\def\sectionautorefname{Section}
		\def\subsectionautorefname{Subsection}
		\def\subsubsectionautorefname{Subsubsection}
		\def\figureautorefname{Figure}
		\def\tableautorefname{Table}
		\def\quadroautorefname{Chart}
		\def\pageautorefname{Page}
		\def\equationautorefname{Equation}
		%	
		% Muda os labels das figuras e tabelas para o idioma escolhido
		\addto\captionsbrazil{\renewcommand{\figurename}{Figure}}
		\addto\captionsbrazil{\renewcommand{\tablename}{Table}}
		%						     
		% Dados da instituição
		\instituicao{Federal University of Rio Grande do Sul}
		\newcommand{\escola}{Interdisciplinary Center for New Technologies in Education}
		\newcommand{\ppg}{Postgraduate Program in Informatics in Education}
		\preambulo{\imprimirtipotrabalho~presented to the \ppg~of the \imprimirinstituicao~as part of the requirements of the \tituloobtido.}
		%
		% Titulo do sumário
		\addto\captionsbrazil{\renewcommand{\contentsname}{Summary}}
		%
		% Titulo dos agradecimentos, lista de abreviaturas e siglas, lista de simbolos
		\renewcommand{\agradecimentosname}{Acknowledgements}
		\renewcommand{\listadesiglasname}{List of abbreviations and acronyms}
		\renewcommand{\listadesimbolosname}{List of symbols}
		%
		% Titulo da bibliografia
		\newcommand{\txtbib}{
			\addcontentsline{toc}{chapter}{REFERENCES}}
		%
		% Titulo dos apendices e anexos
		\newcommand{\txtanexos}{
			\renewcommand{\appendixtocname}{ANNEXES}
			\renewcommand{\anexoname}{ANNEX}
			\renewcommand{\anexosname}{ANNEXES}}
		\newcommand{\txtapendices}{
			\renewcommand{\appendixtocname}{APPENDIXES}
			\renewcommand{\apendicename}{APPENDIX}
			\renewcommand{\apendicesname}{APPENDIXES}}
		% Tradução folha de rosto
		\newcommand{\txtorientador}{Supervisor}
		\newcommand{\txtcoorientador}{Co-supervisor}
		\newcommand{\txtcoordenadordo}{Coordinator of the}
		\newcommand{\txtbancaexaminadora}{Board of Examiners}
		\newcommand{\txttextofolhaderosto}{
			\OnehalfSpacing{This \MakeTextLowercase{\imprimirtipotrabalho} was considered suitable for obtaining the title of \MakeUppercase{\tituloobtido}, in the field of \linhadepesquisa. Its final version was approved by the supervising professor and the \ppg~of the \imprimirinstituicao.}}
		\newcommand{\txttextofolhaderostoquali}{
			\OnehalfSpacing{Text presented as a requirement for \MakeTextLowercase{\imprimirtipotrabalho} in the field of \linhadepesquisa~of the \ppg~of the \imprimirinstituicao.}}
		%
		% Documento, curso e título
		\ifnum\vardoctype=0
			\tipotrabalho{Doctoral Thesis}
			\newcommand{\tipotrabalhocurto}{Thesis}
			\newcommand{\cursorealizado}{Doctor of Informatics in Education}
			\newcommand{\tituloobtido}{Doctor in Informatics in Education}
		\else \ifnum\vardoctype=2
				\tipotrabalho{Doctoral thesis project}
				\newcommand{\tipotrabalhocurto}{Qualification}
				\newcommand{\cursorealizado}{Doctor of Informatics in Educatio}
				\newcommand{\tituloobtido}{Doctor in Informatics in Educatio}
			\fi \fi
%
% Definindo a linha de pesquisa

\ifnum\varlinha=0
	\renewcommand{\linhadepesquisa}{Computerized Environments and Distance Learning}
\else \ifnum\varlinha=1
		\newcommand{\linhadepesquisa}{Paradigms for Research on Scientific and Technological Education}
	\else \ifnum\varlinha=2
			\newcommand{\linhadepesquisa}{Digital Interfaces in Education, Art, Language and Cognition}
		\fi \fi
	%
	% Nome dos quatros e titulo da lista dos quadros
	\renewcommand{\quadroname}{\MakeUppercase{Chart}}
	\newcommand{\listofquadrosname}{List of Charts}
	%
	% Titulo da lista de tabelas
	\newcommand{\txtlisttablename}{
		\renewcommand{\listtablename}{List of Tables}}
	%
	% Titulo da lista de figuras
	\newcommand{\txtlistfigurename}{
		\renewcommand{\listfigurename}{List of Figures}}
	%
	% Texto do pacote backref
	% Usado sem a opção hyperpageref de backref
	\renewcommand{\backrefpagesname}{Cited on the pages:~}
	% Texto padrão antes do número das páginas
	\renewcommand{\backref}{}
	% Define os textos da citação
	\renewcommand*{\backrefalt}[4]{
		\ifcase #1 %
			No citations.%
		\or
			One citation in page #2.%
		\else
			Citation #1 times in pages #2.%
		\fi}%
	%
\fi
\fi
\fi
%
%
% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
% 	Macros para imprimir os elementos pretextuais
%	---------------------------------------------
%
%
% Ficha catalográfica
\newcommand{\imprimirficha}{%
	\includepdf[pages={1}]{./pre/ficha}
}
%
% Folha de aprovação
\newcommand{\imprimirfolhadeaprovacao}{%
	\begin{folhadeaprovacao}

		\begin{center}
			{\ABNTEXchapterfont\large\MakeUppercase{\imprimirautor}}

			\vspace*{\fill}
			\begin{center}
				\OnehalfSpacing{\ABNTEXchapterfont\bfseries\Large\MakeUppercase{\imprimirtitulo}}
			\end{center}
			\vspace*{\fill}
			\if \vardoctype 3
				\txttextofolhaderostoquali
			\else \if \vardoctype 2
					\txttextofolhaderostoquali
				\else
					\txttextofolhaderosto
				\fi \fi
			% melhorar o espaçamento entre linhas dessa parte
			\vspace*{20pt}
		\end{center}
		\begin{center}
			\imprimirlocal, \datacompleta
		\end{center}
		\vspace*{20pt}
		\begin{flushright}

			\IfStrEq{\possuicoorientador}{SIM}{
				\begin{minipage}{0.52\textwidth}
					\begin{flushright}
						\imprimirorientador \\ \titorientador \\ \txtorientador
						\vspace{7mm}
					\end{flushright}
				\end{minipage}
				\hfill
				\begin{minipage}{0.47\textwidth}
					\begin{flushright}
						\imprimircoorientador \\ \titcoorientador \\ \txtcoorientador
						\vspace{7mm}
					\end{flushright}
				\end{minipage}}{
				\imprimirorientador \\ \titorientador \\ \txtorientador
				\vspace{7mm}}
			%	
			\vspace*{20pt}
			\\ \coordenador \\ \titcoordenador \\ \txtcoordenadordo~ \abrevppg/\abrevinstituicao
			\vspace{36pt}
			%
			\\ \textbf{\MakeUppercase{\txtbancaexaminadora}}
			\vspace{36pt}
			%
			\if \membrosbanca 1
				\\ \textbf{\gettext{1}~(\gettext{2})} \\ \gettext{3} \vspace{20pt}
			\else \if \membrosbanca 2
					\\ \textbf{\gettext{1}~(\gettext{2})} \\ \gettext{3} \vspace{20pt}
					\\ \textbf{\gettext{4}~(\gettext{5})} \\ \gettext{6} \vspace{20pt}
				\else \if \membrosbanca 3
						\\ \textbf{\gettext{1}} \\ \gettext{2} \vspace{20pt}
						\\ \textbf{\gettext{4}~(\gettext{5})} \\ \gettext{6} \vspace{20pt}
						\\ \textbf{\gettext{7}~(\gettext{8})} \\ \gettext{9} \vspace{20pt}
					\else \if \membrosbanca 4
							\\
							\begin{minipage}[t]{0.52\textwidth}
								\begin{flushright}
									\textbf{\gettext{1}~(\gettext{2})} \\ \gettext{3} \vspace{20pt}
									\\ \textbf{\gettext{7}~(\gettext{8})} \\ \gettext{9} \vspace{20pt}
								\end{flushright}
							\end{minipage}
							\hfill
							\begin{minipage}[t]{0.47\textwidth}
								\begin{flushright}
									\textbf{\gettext{4}~(\gettext{5})} \\ \gettext{6} \vspace{20pt}
									\\ \textbf{\gettext{10}~(\gettext{11})} \\ \gettext{12} \vspace{20pt}
								\end{flushright}
							\end{minipage}
						\else \if \membrosbanca 5
								\\
								\begin{minipage}[t]{0.52\textwidth}
									\begin{flushright}
										\textbf{\gettext{1}~(\gettext{2})} \\ \gettext{3} \vspace{12pt}
										\\ \textbf{\gettext{7}~(\gettext{8})} \\ \gettext{9} \vspace{12pt}
										\\ \textbf{\gettext{13}~(\gettext{14})} \\ \gettext{15} \vspace{12pt}
									\end{flushright}
								\end{minipage}
								\hfill
								\begin{minipage}[t]{0.47\textwidth}
									\begin{flushright}
										\textbf{\gettext{4}~(\gettext{5})} \\ \gettext{6} \vspace{12pt}
										\\ \textbf{\gettext{10}~(\gettext{11})} \\ \gettext{12} \vspace{12pt}
									\end{flushright}
								\end{minipage}
							\else \if \membrosbanca 6
									\\
									\begin{minipage}[t]{0.52\textwidth}
										\begin{flushright}
											\textbf{\gettext{1}~(\gettext{2})} \\ \gettext{3} \vspace{12pt}
											\\ \textbf{\gettext{7}~(\gettext{8})} \\ \gettext{9} \vspace{12pt}
											\\ \textbf{\gettext{13}~(\gettext{14})} \\ \gettext{15} \vspace{12pt}
										\end{flushright}
									\end{minipage}
									\hfill
									\begin{minipage}[t]{0.47\textwidth}
										\begin{flushright}
											\textbf{\gettext{4}~(\gettext{5})} \\ \gettext{6} \vspace{12pt}
											\\ \textbf{\gettext{10}~(\gettext{11})} \\ \gettext{12} \vspace{12pt}
											\\ \textbf{\gettext{16}~(\gettext{17})} \\ \gettext{18} \vspace{12pt}
										\end{flushright}
									\end{minipage}
								\else
								\fi \fi \fi \fi \fi \fi
			%	
		\end{flushright}

		\vspace*{\fill}
		\vspace*{\fill}

	\end{folhadeaprovacao}
}
%
% Errata
\newcommand{\imprimirerrata}{%
	\begin{errata}
		\SingleSpacing{\noindent \MakeUppercase{\citarautor}~{\bfseries \fontsize{12}{12} \imprimirtitulo}. \imprimirdata. \thelastpage p. \tipotrabalhocurto~(\cursorealizado) -- \ppg, \imprimirinstituicao, \imprimirlocal.}

		\input{\pathpre errata}
		\noindent
	\end{errata}
}
%
% Dedicatória
\newcommand{\imprimirdedicatoria}{%
	\begin{dedicatoria}
		\vspace*{\fill}
		\begin{flushright}
			\input{\pathpre dedicatoria}
		\end{flushright}
	\end{dedicatoria}
}
%
% Agradecimentos
\newcommand{\imprimiragradecimentos}{%
  \begingroup
    \aliaspagestyle{plain}{empty}%
    \aliaspagestyle{chapter}{empty}%
    \begin{agradecimentos}
      \thispagestyle{empty}%
      \pagestyle{empty}%
      \input{\pathpre agradecimentos}
    \end{agradecimentos}
  \endgroup
}
%
% Epígrafe
\newcommand{\imprimirepigrafe}{%
	\begin{epigrafe}
		\vspace*{\fill}
		\begin{flushright}
			\input{\pathpre epigrafe}
		\end{flushright}
	\end{epigrafe}
}
%
% Resumo em Português e se for o caso, espanhol
\newcommand{\imprimirresumo}{%
	%\setlength{\absparsep}{18pt} % ajusta o espaçamento dos parágrafos do resumo
	\if \varlingua 1
		\begin{resumo}[Resumen]
			%		\SingleSpacing{\MakeUppercase{\citarautor}~{\bfseries \fontsize{12}{12} \imprimirtitulo}. \imprimirdata. \thelastpage p. \tipotrabalhocurto~(\cursorealizado) -- \ppg, \imprimirinstituicao, \imprimirlocal.}
			\begin{otherlanguage*}{spanish}

				\OnehalfSpacing{\input{\pathpre resumen}} \vskip 24pt

				\noindent
				\textbf{Palabras-clave}: \textit{\varpalabrasclave}.
			\end{otherlanguage*}
		\end{resumo}
	\fi
	\begin{resumo}[Resumo]
		%	\SingleSpacing{\MakeUppercase{\citarautor}~{\bfseries \fontsize{12}{12} \imprimirtitulo}. \imprimirdata. \thelastpage p. \tipotrabalhocurto~(\cursorealizado) -- \ppg, \imprimirinstituicao, \imprimirlocal.}

		\OnehalfSpacing{\input{\pathpre resumo}} \vskip 24pt

		\textbf{Palavras-chave}: \textit{\varpalavraschaves}.
	\end{resumo}
}
%
% Resumo em outra lingua
\newcommand{\imprimirabstract}{%
	\begin{resumo}[Abstract]
		%	\SingleSpacing{\noindent \MakeUppercase{\citarautor}~{\bfseries \fontsize{12}{12} \imprimirtitulo}. \imprimirdata. \thelastpage p. \tipotrabalhocurto~(\cursorealizado) -- \ppg, \imprimirinstituicao, \imprimirlocal.}
		\begin{otherlanguage*}{english}

			\OnehalfSpacing{\input{\pathpre abstract}} \vskip 24pt

			\noindent
			\textbf{Keywords}: \textit{\varkeywords}.
		\end{otherlanguage*}
	\end{resumo}
}
%
% Imprimir lista de figuras
\newcommand{\imprimirlistafiguras}{%
	\txtlistfigurename
	\pdfbookmark[0]{\listfigurename}{lof}
	\listoffigures*
	\cleardoublepage
}
%
% Imprimir lista de quadros
\newcommand{\imprimirlistaquadros}{%
	\pdfbookmark[0]{\listofquadrosname}{loq}
	\listofquadros*
	\cleardoublepage
}
%
% Imprimir lista de tabelas
\newcommand{\imprimirlistatabelas}{%
	\txtlisttablename
	\pdfbookmark[0]{\listtablename}{lot}
	\listoftables*
	\cleardoublepage
}
%
% Imprimir lista de abreviaturas e siglas
\newcommand{\imprimirlistasiglas}{%
  \begingroup
    \aliaspagestyle{plain}{empty}%
    \aliaspagestyle{chapter}{empty}%
    \begin{siglas}
      \thispagestyle{empty}%
      \pagestyle{empty}%
      \input{\pathpre siglas}
    \end{siglas}
  \endgroup
}
%
%
% inserir lista de símbolos
\newcommand{\imprimirlistasimbolos}{%
	\begin{simbolos}
		\input{\pathpre simbolos}
	\end{simbolos}
}
%
% Imprimir o sumario
\newcommand{\imprimirsumario}{%
	\pdfbookmark[0]{\contentsname}{toc}
	\tableofcontents*
	\cleardoublepage
}
% 
%
% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
% 	Macros para imprimir os elementos postextuais
%	---------------------------------------------
%
\newcommand{\tituloreferencias}{%
    \ifnum\varlingua=0
        \renewcommand{\bibname}{Referências}%
    \else\ifnum\varlingua=1
        \renewcommand{\bibname}{Referencias}%
    \else\ifnum\varlingua=2
        \renewcommand{\bibname}{References}%
    \fi\fi\fi
}

%
% Imprimir capa apêndice
\newcommand{\imprimircapaapendices}{%
	\addtocontents{toc}{\protect \setcounter{tocdepth}{-1}}     %Remove capítulos e seções dos apêndices e anenos no sumário
	\apendices
	\txtapendices
	\partpage
}
%
% Imprimir capa anexos
\newcommand{\imprimircapaanexos}{%
	\anexos
	\txtanexos
	\partpage
}
%
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
% 	Reconfigurando macros do abntex2 (capa e folha de rosto)
%	--------------------------------------------------------
%
% Imprimir capa
\renewcommand{\imprimircapa}{%
	\begin{capa}%
		\begin{center}
			{ \fontsize{12}{12}
				\MakeUppercase{\imprimirinstituicao} \\
				\MakeUppercase{\escola} \\
				\MakeUppercase{\ppg} \\
			}
		\end{center}


		% Autor\
		\vspace{60pt}
		\begin{center}
			{ \fontsize{12}{12}
				\MakeUppercase{\imprimirautor}
			}
		\end{center}
		\vspace{90pt}

		% Título
		\vspace{10pt}
		\begin{center}
			{
				\fontsize{12}{12}
				\MakeUppercase{\imprimirtitulo}
			}
		\end{center}
		\vspace{90pt}

		% Orientador
		\begin{center}
			{ \fontsize{12}{12}
				\txtorientador: \imprimirorientador \\
				\txtcoorientador: \imprimircoorientador
			}

			\vfill

			% Parte de baixo da página
			\begin{center}
				{ \fontsize{12}{12}
					\imprimirlocal\\
					\imprimirdata
				}
			\end{center}

		\end{center}
	\end{capa}
}


%
% Imprimir folha de rosto
\renewcommand{\imprimirfolhaderosto}{%
	\begin{folhaderosto}%

		\cleardoublepage
		\pagenumbering{arabic}  % reinicia a numeração de página
		\thispagestyle{empty} % Não mostra o número na Página de Rosto

		\begin{center}
			{ \fontsize{12}{12}
				\MakeUppercase{\imprimirautor}
			}
		\end{center}

		%\vspace*{\fill} % Joga o cabeçalho no topo da página

		% Título
		\vspace{90pt}
		\begin{center}
			\begin{center}
				{ \fontsize{12}{12}
					\MakeUppercase{\imprimirtitulo}
				}\\
			\end{center}


			% Título obtido
			\vspace{96pt}
			\begin{flushright}
				\begin{minipage}{0.65\textwidth}
					{ \fontsize{12}{12}
						\imprimirpreambulo \\ \\
						\txtorientador: \imprimirorientador \\
						\txtcoorientador: \imprimircoorientador
					}
				\end{minipage}
			\end{flushright}

			\vfill

			% Parte de baixo da página
			\begin{center}
				{ \fontsize{12}{12}
					\imprimirlocal\\
					\imprimirdata
				}
			\end{center}

		\end{center}
	\end{folhaderosto}
}
%

\endinput