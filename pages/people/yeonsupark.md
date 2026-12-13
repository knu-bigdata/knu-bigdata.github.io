---
layout: person_page
permalink: /people/yeonsupark/
title: Yeonsu Park
---

<h2 style="font-size: 2.25rem; border-bottom: none; margin-top: 1rem; margin-bottom: 1rem; font-weight: bold;">Yeonsu Park</h2>

<p style="line-height: 1.4; margin-bottom: 1.5rem; font-size: 0.8rem;">
Assistant Professor, <a href="https://bigdata.kangwon.ac.kr">Big Data Lab</a>, <a href="https://cse.kangwon.ac.kr">Department of Computer Science and Engineering</a>, <a href="https://wwwk.kangwon.ac.kr/english/index.do">Kangwon National University</a><br>
📍 Office: 407 Hanbit Hall<br>
📞 Phone: +82-33-250-8446<br>
📧 Email: <a href="mailto:yeonsu.park@kangwon.ac.kr">yeonsu.park@kangwon.ac.kr</a><br>
<a href="https://scholar.google.com/citations?user=DdYOuJkAAAAJ">Google Scholar</a> | <a href="https://dblp.org/pid/266/5948-1.html">DBLP</a> | <a href="https://orcid.org/0009-0001-9355-2140">ORCID</a> | <a href="https://www.linkedin.com/in/yeonsu-park">LinkedIn</a> | <a href="https://github.com/park-yeonsu">GitHub</a> | <a href="/assets/cv/cv-yeonsupark.pdf">CV</a>
</p>

I am an Assistant Professor in the [Department of Computer Science and Engineering](https://cse.kangwon.ac.kr/cse/) at [Kangwon National University](https://wwwk.kangwon.ac.kr/english/index.do), where I lead the [Big Data Lab](https://bigdata.kangwon.ac.kr). Previously, I was a postdoctoral research scientist at [POSTECH](https://postech.ac.kr/eng). I received my Ph.D. in Computer Science and Engineering from [POSTECH](https://postech.ac.kr/eng), where I was fortunate to be advised by Professor Wook-Shin Han. Before that, I obtained my B.S. degree in Software Engineering from [Sungkyunkwan University](https://www.skku.edu/eng/). My research interests include big data processing, query processing, and query optimization.

<h2 style="font-size: 1.5rem; margin-bottom: 1rem; font-weight: bold;">Education</h2>

* **Ph.D. in Computer Science and Engineering**, POSTECH <span style="float: right;">Feb. 2018 -- Feb. 2024</span>
  * Dissertation: Scalable Execution of Massive Number of Small Queries in Spark
  * Advisor: Prof. Wook-Shin Han

* **B.S. in Software Engineering**, Sungkyunkwan University <span style="float: right;">Mar. 2011 -- Feb. 2017</span>
  * Graduated with 1st rank in Dept. of Software
  * GPA: 4.35/4.5 (Major-only GPA: 4.43/4.5)
  * Took leave of absence for two years (for mandatory military service)


<h2 style="font-size: 1.5rem; margin-bottom: 1rem; font-weight: bold;">Employment</h2>

*   **Assistant Professor**, Kangwon National University, Republic of Korea <span style="float: right;">Sep. 2024 -- Present</span>
*   **Postdoctoral Research Scientist**, POSTECH, Republic of Korea <span style="float: right;">Feb. 2024 -- Aug. 2024</span>
*   **Researcher**, POSTECH, Republic of Korea <span style="float: right;">Oct. 2017 -- Feb. 2018</span>
*   **Software Engineer Intern**, NCSOFT, Republic of Korea <span style="float: right;">Jan. 2012 -- Feb. 2012</span>

<h2 style="font-size: 1.5rem; margin-bottom: 1rem; font-weight: bold;">Research Interests</h2>

Big Data Processing, Database Query Processing and Optimization, Algorithms


<h2 style="font-size: 1.5rem; margin-bottom: 1rem; font-weight: bold;">Publications</h2>

<h3 style="font-size: 1.2rem; margin-top: 1.5rem; margin-bottom: -0.25rem; font-weight: bold;">Peer-Reviewed Articles</h3>

<div class="publication-legend mb-3">
  <p class="small mb-0" style="font-size: 0.8rem;"><sup>*</sup>: These authors contributed equally.<br><sup>†</sup>: Corresponding authors.</p>
</div>

{% assign filtered_pubs = '' | split: '' %}
{% for pub in site.data.publications %}
  {% assign author_text = pub.author | strip_html %}
  {% if author_text contains page.title %}
    {% assign filtered_pubs = filtered_pubs | push: pub %}
  {% endif %}
{% endfor %}
{% assign pubs = filtered_pubs | group_by: "year" | sort: "name" | reverse %}
{% for year_group in pubs %}
  {% for paper in year_group.items %}
  <div class="publication lh-sm" style="margin-bottom: 1rem;">
    <p class="h5 my-1" style="font-size: 1rem; font-weight: bold;">
      {{ paper.title }}
    </p>
    {% assign formatted_author = paper.author | replace: " and ", ", " %}
    {% capture bold_name %}<b>{{ page.title }}</b>{% endcapture %}
    {% assign formatted_author = formatted_author | replace: page.title, bold_name %}
    <p class="my-1" style="font-size: 0.9rem;">{{ formatted_author }}</p>
    {% if paper.abbrev %}
      <p class="my-1 text-conf" style="font-size: 0.9rem;">{% if paper.venue %}{{ paper.venue }}{% endif %} {% if paper.abbrev %}({{ paper.abbrev | safe }}){% endif %}, {% if paper.year %}{{ paper.year }}{% endif %}</p>
    {% else %}
      <p class="my-1 text-conf" style="font-size: 0.9rem;">{% if paper.venue %}{{ paper.venue }}{% endif %}{% if paper.year %}, {{ paper.year }}{% endif %}</p>
    {% endif %}
    <p class="my-1" style="font-size: 0.9rem;">
      {% if paper.file %}
        {% assign paper_url = "" %}
        {% if paper.file contains "http://" or paper.file contains "https://" %}
          {% assign paper_url = paper.file %}
        {% else %}
          {% assign paper_url = "assets/publications/" | append: paper.file | append: ".pdf" | relative_url %}
        {% endif %}
        <a href="{{ paper_url }}"><i class="fa-regular fa-file-lines"></i> paper</a>
        &nbsp;&nbsp;
      {% endif %}
      {% if paper.slides %}
        {% assign slides_url = "assets/publications/" | append: paper.slides | append: ".pdf" | relative_url %}
        <a href="{{ slides_url }}"><i class="fa-regular fa-file-powerpoint"></i> slides</a>
        &nbsp;&nbsp;
      {% endif %}
      {% if paper.code %}
      <a href="{{ paper.code }}"><i class="fa-regular fa-file-code"></i> code</a>
      {% endif %}
    </p>
  </div>
  {% endfor %}
{% endfor %}

<h3 style="font-size: 1.2rem; margin-top: 2rem; margin-bottom: 1rem; font-weight: bold;">Patents</h3>

{% assign filtered_patents = '' | split: '' %}
{% for patent in site.data.patents %}
  {% assign author_text = patent.author | strip_html %}
  {% if author_text contains page.title %}
    {% assign filtered_patents = filtered_patents | push: patent %}
  {% endif %}
{% endfor %}
{% assign patents = filtered_patents | group_by: "year" | sort: "name" | reverse %}
{% for year_group in patents %}
  {% for patent in year_group.items %}
  <div class="publication lh-sm" style="margin-bottom: 1rem;">
    <p class="h5 my-1" style="font-size: 1rem; font-weight: bold;">
      {{ patent.title }}
    </p>
    <p class="my-1" style="font-size: 0.9rem;">{{ patent.author | replace: " and ", ", " | safe }}</p>
    <p class="my-1 text-conf" style="font-size: 0.9rem;">{% if patent.type %}{{ patent.type }}{% endif %}, Application No. {{ patent.application_no }}, ({{ patent.status }}: {{ patent.filed_date }}){% if patent.grant_date %}, (Granted: {{ patent.grant_date }}){% endif %}</p>
  </div>
  {% endfor %}
{% endfor %}

<h2 style="font-size: 1.5rem; margin-top: 2rem; margin-bottom: 1rem; font-weight: bold;">Research Grants</h2>

* **Towards Quality-Certified and Cost-Efficient Semantic-Relational Query Optimization** <span style="float: right;">Jun. 2026 -- Jun. 2027</span>
  * Google, Google Cloud Research Credits Program
  * Role: Principal Investigator (PI) <span style="float: right;">USD 5,000 (credits)</span>

* **Integrated Optimization of LLM Inference and Database Storage Architecture via Composite Reuse Scheduling** <span style="float: right;">Apr. 2026 -- Jan. 2027</span>
  * Kangwon National University, New Faculty Start-Up Grant
  * Role: Principal Investigator (PI) <span style="float: right;">KRW 15,000,000</span>

* **An Intelligent Query Batch Generation System for Large-Scale Query Processing in Big Data Platforms** <span style="float: right;">Mar. 2026 -- Feb. 2029</span>
  * National Research Foundation of Korea (NRF), Young Researcher Program
  * Role: Principal Investigator (PI) <span style="float: right;">KRW 300,000,000</span>

* **A Study on Large Language Models for Semantic Join** <span style="float: right;">Apr. 2025 -- Jan. 2026</span>
  * Kangwon National University, New Faculty Start-Up Grant
  * Role: Principal Investigator (PI) <span style="float: right;">KRW 15,000,000</span>

<h2 style="font-size: 1.5rem; margin-top: 2rem; margin-bottom: 1rem; font-weight: bold;">Awards and Honors</h2>

* **Google Conference Scholarship** <span style="float: right;">2023</span>
* **Samsung Humantech Paper Award (Computer Science & Engineering)** <span style="float: right;">2020</span>
  * *Silver Prize*
* **Graduation with 1st rank in Dept. of Software, Sungkyunkwan University** <span style="float: right;">2017</span>
* **ACM International Collegiate Programming Contest (ACM-ICPC) World Finals** <span style="float: right;">2014</span>
  * *Special Award*
  * *45th Place*
* **ACM International Collegiate Programming Contest (ACM-ICPC) Asia Regional (Korea Site)** <span style="float: right;">2013</span>
  * *4th Place*
* **ACM International Collegiate Programming Contest (ACM-ICPC) World Finals** <span style="float: right;">2013</span>
  * *48th Place*
* **ACM International Collegiate Programming Contest (ACM-ICPC) Asia Regional (Korea Site)** <span style="float: right;">2012</span>
  * *2nd Place*
* **Sungkyun Software Scholarship** <span style="float: right;">2011 -- 2016</span>
* **Dean's List, College of Computing, Sungkyunkwan University** <span style="float: right;">2011 -- 2016</span>
  * *Recognized on the Dean's List for seven semesters*
* **Korea Olympiad in Informatics (KOI)** <span style="float: right;">2009</span>
  * *Silver Medal*

<h2 style="font-size: 1.5rem; margin-top: 2rem; margin-bottom: 1rem; font-weight: bold;">Academic Talks</h2>

*   Department of Computer Science and Engineering, UNIST, Ulsan, Republic of Korea <span style="float: right;">May 2026</span>
*   IEEE ICDE 2026, Montreal, Canada <span style="float: right;">May 2026</span>
*   Department of Intelligent Semiconductor Engineering, Ajou University, Suwon, Republic of Korea <span style="float: right;">Nov. 2025</span>
*   School of Computer Science and Engineering, Kyungpook National University, Online <span style="float: right;">Jun. 2025</span>
*   Graduate School of Data Science, Kangwon National University, Chuncheon, Republic of Korea <span style="float: right;">Mar. 2025</span>
*   ACM SIGMOD 2023, Seattle, WA, USA <span style="float: right;">Jun. 2023</span>
*   Top Conference Session, Korea Computer Congress 2020 (Virtual) <span style="float: right;">Jul. 2020</span>
*   ACM SIGMOD 2020, Portland, OR, USA (Virtual) <span style="float: right;">Jun. 2020</span>
*   SAP Labs Korea, Seoul, Republic of Korea <span style="float: right;">Nov. 2019</span>

<h2 style="font-size: 1.5rem; margin-top: 2rem; margin-bottom: 1rem; font-weight: bold;">Academic Service</h2>

*   **Program Committee Member**, International Conference on Learning Representations (ICLR) <span style="float: right;">2027</span>
*   **Program Committee Member**, AAAI Conference on Artificial Intelligence (AAAI) <span style="float: right;">2026 -- 2027</span>
*   **Program Committee Member**, International Conference on Database Systems for Advanced Applications (DASFAA) <span style="float: right;">2026 -- 2027</span>
*   **Program Committee Member**, KIISE Korean DataBase Conference (KDBC) <span style="float: right;">2025</span>
*   **Member of the Board of Directors**, KIISE Data Society of Korea <span style="float: right;">2025 -- Present</span>
*   **Reviewer**, SIGMOD Record <span style="float: right;">2024</span>

<h2 style="font-size: 1.5rem; margin-top: 2rem; margin-bottom: 1rem; font-weight: bold;">Teaching Experience</h2>

*   **Database (4471030, 48400038)**, Instructor, Kangwon National University <span style="float: right;">Fall 2024 – 2026</span>
*   **Algorithms (4471016, 48400015)**, Instructor, Kangwon National University <span style="float: right;">Fall 2024 – 2026</span>
*   **Database Programming (4471039)**, Instructor, Kangwon National University <span style="float: right;">Spring 2025 – 2026</span>
*   **Data Structures (4471010)**, Instructor, Kangwon National University <span style="float: right;">Spring 2025 – 2026</span>
*   **Advanced Data Programming (238048)**, Instructor, Kangwon National University <span style="float: right;">Spring 2025</span>
*   **Computer Programming 2 (48400006)**, Instructor, Kangwon National University <span style="float: right;">Fall 2026</span>
*   **C Programming (1410033)**, Instructor, Kangwon National University <span style="float: right;">Fall 2024</span>
*   **Database System (CSED421)**, Teaching Assistant, POSTECH <span style="float: right;">Spring 2021</span>
*   **Database System (CSED421)**, Teaching Assistant, POSTECH <span style="float: right;">Fall 2020</span>
*   **Advanced Data Programming**, Teaching Assistant, Samsung <span style="float: right;">2020</span>
*   **Database System (CSED421)**, Teaching Assistant, POSTECH <span style="float: right;">Fall 2019</span>

<p style="text-align: right; color: #888; font-size: 0.9rem; margin-top: 2rem;">Last Updated: Dec. 2026</p>

