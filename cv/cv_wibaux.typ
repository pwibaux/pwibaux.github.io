// CV of Pauline Wibaux. Build:  quarto typst compile cv/cv_wibaux.typ files/cv_wibaux.pdf
// Content: the former CV (Google Drive PDF, 2026) plus the items added on the website since
// (IFE WP 2026-17, CITP WP 048, GeoDep IFE WP 2026-16, Cahiers français 2026, IFE blog 2026).

// Black and sober (LaTeX look), after the reference CV the user gave (isabellemejean.com).

#set document(title: "Pauline Wibaux, CV", author: "Pauline Wibaux")
#set page(paper: "a4", margin: (x: 22mm, top: 20mm, bottom: 18mm),
  footer: context [
    #set text(8pt)
    Pauline Wibaux · CV · December 2026 #h(1fr) #counter(page).display("1 / 1", both: true)
  ])
#set text(font: "New Computer Modern", size: 10pt, lang: "en", fill: black)
#set par(leading: 0.5em, justify: false, spacing: 0.5em)
#set block(spacing: 0.5em)
#show link: it => it

// --- Helpers --------------------------------------------------------------------------
#let section(title) = block(sticky: true, above: 16pt, below: 7pt)[
  #text(12pt, weight: "bold", title)
  #v(1pt)
  #line(length: 100%, stroke: 0.5pt + black)
]
#let sub(title) = block(sticky: true, above: 8pt, below: 5pt,
  grid(columns: (24mm, 1fr), column-gutter: 4mm, [], text(weight: "bold", title)))

// A row: date on the left, content on the right
#let entry(date, body) = {
  grid(columns: (24mm, 1fr), column-gutter: 4mm,
    date, body)
  v(4.5pt)
}
// A plain item (publication, talk...) aligned with the entry content
#let item(body) = {
  grid(columns: (24mm, 1fr), column-gutter: 4mm, [], body)
  v(4pt)
}
#let note(body) = emph(body)

// --- Header -----------------------------------------------------------------------------
// Light header in the same black style as the body. IFE address = OFCE address.
#align(center, text(20pt, weight: "bold")[Pauline Wibaux])
#v(14pt)
#grid(columns: (1fr, 1fr), column-gutter: 10mm,
  [
    French Institute of Economics (IFE) \
    Sciences Po Paris \
    10, place de Catalogne \
    75014 Paris, France
  ],
  align(right)[
    #link("mailto:pauline.wibaux@sciencespo.fr")[pauline.wibaux\@sciencespo.fr] \
    #link("https://pwibaux.github.io")[pwibaux.github.io] \
    \
    Last update: December 2026
  ],
)
#v(4pt)

// --- Positions --------------------------------------------------------------------------
#section[Current Position]
#entry[2021–present][*French Institute of Economics (IFE-CEPII), Sciences Po Paris* \
  Economist, International Trade Department]

#section[Education]
#entry[2016–2021][*Université Paris 1 Panthéon-Sorbonne, Paris School of Economics* \
  PhD in International Economics, September 2021. Supervisor: Agnès Bénassy-Quéré \
  #note[Committee: Lionel Fontagné, Meredith Crowley, Cédric Tille, Jérôme Héricourt, Philippe Martin]]
#entry[Spring 2020][*Centre for Macroeconomics, London School of Economics* \
  Visiting scholar, invited by Ricardo Reis]
#entry[2015–2016][*Université Paris 1 Panthéon-Sorbonne, Paris School of Economics* \
  MSc in Theoretical and Empirical Economics (ranked 3rd)]
#entry[2014–2015][*Université Paris 1 Panthéon-Sorbonne, Paris School of Economics* \
  MA in Economics, Theoretical and Empirical Economics]

#section[Professional Experience]
#entry[2020–2021][*International Monetary Fund* \
  Research Officer, Research Department, Development Macroeconomics Division]
#entry[2019–2020][*Université Paris 1 Panthéon-Sorbonne* \
  Research Fellow and Teaching Assistant (ATER)]
#entry[Jun.–Aug. 2018][*International Monetary Fund* \
  Fund Internship Program, Research Department]
#entry[Jun.–Jul. 2015][*Conseil d'Analyse Économique* \ Intern]
#entry[Jun.–Jul. 2014][*CEPII* \ Intern]

// --- Research ---------------------------------------------------------------------------
#section[Research]
#sub[Working papers]
#item[#link("https://ife.eco/ofce/wp/2026/17/v0/")[_Trade policy cooperation under the World Trade Organisation, 1995–2019_], with Meredith Crowley. IFE Working Paper No. 2026-17, December 2026; CITP Working Paper No. 048, 2026.]
#item[_GeoDep: a database of trade dependencies_, with Kévin Lefebvre. IFE Working Paper No. 2026-16, 2026. Interactive explorer: #link("https://ofce.shinyapps.io/geodep/")[ofce.shinyapps.io/geodep].]
#item[_Retaliation through temporary trade barriers_, with Davide Furceri, Jonathan Ostry and Chris Papageorgiou. IMF Working Paper No. 2023/099; CEPR Discussion Paper No. 17853; CEPII Working Paper No. 2023-08.]

#sub[Publications]
#item[_Pandemic disruptions in global supply chains: evidence on trade values and prices from French firms_, with Mariya Brussevich and Chris Papageorgiou. _Canadian Journal of Economics_, 59(3), 2026, pp. 1039–1071. #note[Earlier version: IMF Working Paper No. 2022/081.]]
#item[_Retaliatory temporary trade barriers: new facts and patterns_, with Davide Furceri, Jonathan Ostry and Chris Papageorgiou. _Journal of Policy Modeling_, 2021.]
#item[_Trade and currency weapons_, with Agnès Bénassy-Quéré and Matthieu Bussière. _Review of International Economics_, 2021. #note[Earlier versions: CEPII Working Paper No. 2018-08; CESifo Working Paper No. 7112; VoxEU column.]]

#sub[Work in progress]
#item[_The size and policy relevance of Europe's borders_, with Keith Head and Thierry Mayer.]
#item[_Trade impact of Chinese economic coercion_, with François Chimits and Vincent Vicard.]

// --- Policy work ------------------------------------------------------------------------
#section[Policy Work]
#sub[Policy briefs and reports]
#item[_What strategy should the European Union adopt in the face of US protectionism?_, with Antoine Bouët, Lionel Fontagné, Houssein Guimbard and Yu Zheng. CEPII Policy Brief No. 2025-51, 2025.]
#item[_Trade dependencies: while China is in a dominant position, the European Union is not without advantages_. La Lettre du CEPII No. 452, 2025.]
#item[_National security tariffs on the auto industry_, with Keith Head, Thierry Mayer and Vincent Vicard. Chapter 24 in G. Gensler, S. Johnson, U. Panizza and B. Weder di Mauro (eds), _The Economic Consequences of the Second Trump Administration: A Preliminary Assessment_, CEPR Press, 2025.]
#item[_Import dependencies: where does the European Union stand?_, with Kévin Lefebvre. CEPII Policy Brief No. 2024-47, 2024.]
#item[_Will the Chinese auto export boom transform into local production in Europe?_, with Thierry Mayer and Vincent Vicard. CEPII Policy Brief No. 2024-45, 2024.]
#item[_European economic security: current practices and further development_, with François Chimits, Conor McCaffrey, Juan Mejino López, Niclas Frederic Poitiers and Vincent Vicard. Rapport d'étude du CEPII No. 2024-01, 2024.]
#item[_EU strategic dependencies: a long view_, with Vincent Vicard. CEPII Policy Brief No. 2023-41, 2023.]

#sub[Book chapters and articles (in French)]
#item["Une industrie en recomposition : état des lieux du marché automobile". _Cahiers français_ No. 454, November 2026, pp. 16–23.]
#item["Le commerce international résiste au tournant protectionniste de Donald Trump", with Houssein Guimbard and Vincent Vicard. In _L'économie mondiale 2027_, La Découverte, 2026.]
#item["Protectionnisme : le retour des frontières économiques". _Cahiers français_, 2025, pp. 26–33.]
#item["L'automobile, secteur emblématique de la mondialisation et de ses bouleversements", with Vincent Vicard. In _L'économie mondiale 2026_, La Découverte, 2025.]
#item["De quoi l'autonomie stratégique ouverte est-elle le nom ?", with Vincent Vicard. In _L'économie mondiale 2023_, La Découverte, 2022.]
#item["Brexit : avec qui échangera le Royaume-Uni ?". In _Je comprends enfin l'économie_, Dunod, 2020.]
#item["La guerre commerciale mondiale va-t-elle avoir lieu ?". Chapter 25 in _Je comprends enfin l'économie_, Dunod, 2019.]

#sub[Blog posts (in French)]
#item["Qui dépend de qui, et pour quels produits ? La nouvelle base GeoDep est en ligne", with Kévin Lefebvre. IFE blog, 4 December 2026.]
#item["Quels premiers impacts des mesures protectionnistes sur la balance commerciale américaine ?". BSI Economics, 14 May 2019.]
#item["Donald Trump vs. Xi Jinping : vers une nouvelle guerre commerciale ?". BSI Economics, 20 June 2018.]

#sub[Media (in French)]
#item["Inflation : le début de la fin ?", _Entendez-vous l'éco ?_, France Culture, 20 April 2023.]
#item["Le retour du protectionnisme ?", _Entendez-vous l'éco ?_, France Culture, 4 January 2023.]
#item["L'économie mondiale vers un précipice ?", _Éco d'ici, éco d'ailleurs_, Radio France Internationale, 6 September 2022.]

// --- Teaching ---------------------------------------------------------------------------
#section[Teaching]
#entry[Spring 2026][*Sciences Po Paris*, School of Management and Impact \ New challenges in international trade]
#entry[Fall 2024][*Sciences Po Paris*, Reims campus \ International Trade and Finance (undergraduate)]
#entry[Aug. 2024][*Genshagen Trilateral Summer School* \ Transatlantic economic relationships]
#entry[Spring 2024][*Université Paris Dauphine-PSL* \ Economic aspects of globalization (undergraduate), teaching assistant for Gianluca Santoni]
#entry[Fall 2023][*Sciences Po Paris*, Nancy campus \ International Trade and Finance (undergraduate)]
#entry[2016–2020][*Université Paris 1 Panthéon-Sorbonne* \
  International trade (in French, undergraduate), teaching assistant for Lionel Fontagné \
  International monetary relations (in French and English, undergraduate), teaching assistant for Agnès Bénassy-Quéré]

// --- Conferences ------------------------------------------------------------------------
#section[Conferences and Seminars]
#entry[2026][STEP Seminar, PSE-Sciences Po Paris (November) · Les Rendez-vous de l'Histoire, Blois (October) · 2nd Junior Workshop in Geoeconomics, Bocconi University (June) · XXI Festival dell'Economia di Trento (May)]
#entry[2025][European Trade Study Group, Milan (September) · International Trade and Industrial Policy in a Changing World, Banque de France (May)]
#entry[2023][Workshop "Shaping Globalization", University of Mainz (December) · 6th Annual UK Trade Policy Observatory Conference, London (December) · Trade Policy Workshop "Trade policies in the new global environment", CEPII (July) · US International Trade Commission Economic Seminar (June)]
#entry[2021][10th PhD Student Conference in International Macroeconomics, Nanterre (June) · 37th Symposium on Money, Banking and Finance (June) · 69th French Economic Association (AFSE) Meeting (June) · CEPII Internal Seminar (February)]
#entry[2020][Junior Macro Workshop, London School of Economics (February)]
#entry[2019][Macro Workshop, Paris School of Economics (January)]
#entry[2018][GSIE Seminar, Paris School of Economics (September) · European Economic Association, Cologne (August) · Research Seminar, RESDM, International Monetary Fund (August) · Research Seminar, CEPII (May) · European Central Bank, Frankfurt (April) · "Capital Flows, Currency Wars and Monetary Policy", NBER, Cambridge (April) · Macro Workshop, Paris School of Economics (March)]
#entry[2017][Workshop "The Role of the Exchange Rate for the Real Economy", Banque de France · 22nd Dynamics, Economic Growth and International Trade (DEGIT), Paris (September) · Research Seminar, Banque de France (July) · 34th Symposium on Money, Banking and Finance, Nanterre (July) · 17th Doctoral Meetings in International Trade and International Finance (RIEF), Lille (June) · 66th French Economic Association (AFSE) Meeting, Nice (June) · GSIE Seminar, Paris School of Economics (May)]

// --- Awards -----------------------------------------------------------------------------
#section[Fellowships, Awards and Grants]
#entry[2020][Research grant (€1,200), CEPREMAP, with Sarah Schneider-Strawczynski]
#entry[2020][PSE PhD International Mobility Grant (€2,700), Paris School of Economics]
#entry[2018][Olivier Blanchard Intern Award, International Monetary Fund]
#entry[2016–2019][Doctoral Fellowship, French Ministry of Research]

// --- Service ----------------------------------------------------------------------------
#section[Professional Activities]
#entry[Referee][China Economic Review, Economics Bulletin, European Economic Review, Journal of International Money and Finance, Journal of the European Economic Association, Review of World Economics]
#entry[Organisation][Graduate Student in International Economics seminar (2017–2019) · First Macro-Trade Workshop, PSE-Banque de France (2019) · 67th French Economic Association congress (AFSE, 2018) · DEGIT XXII Conference (2017)]

#section[Skills]
#entry[Languages][French (native), English (fluent), Spanish (basic)]
#entry[Software][R, Stata, LaTeX, GAMS, Matlab]

// --- References -------------------------------------------------------------------------
#section[References]
#grid(columns: (1fr, 1fr, 1fr), column-gutter: 6mm,
  [*Agnès Bénassy-Quéré* \ #note[Deputy Governor, Banque de France \ Paris School of Economics] \ #text(9pt)[agnes.benassy\@univ-paris1.fr]],
  [*Vincent Vicard* \ #note[Director, International Trade Department \ IFE, Sciences Po Paris] \ #text(9pt)[vincent.vicard\@sciencespo.fr]],
  [*Chris Papageorgiou* \ #note[Division Chief, Development Macroeconomics \ Research Department, IMF] \ #text(9pt)[cpapageorgiou\@imf.org]],
)
