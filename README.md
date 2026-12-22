# Big Data Laboratory at Kangwon National University

Official website repository for the **Big Data Laboratory at Kangwon National University** (`https://bigdata.kangwon.ac.kr`), built with Jekyll and GitHub Pages.

> **유지보수 원칙**: 일상적인 콘텐츠 업데이트(News, Publications, Patents, People, Research)는 HTML/CSS/JS를 수정할 필요 없이 **`_data/*.yml` 파일에 블록 1개만 추가**하면 모든 페이지, 카운트, 모달, 저자 볼드 처리가 자동으로 반영됩니다.

---

## 디렉토리 및 핵심 파일 구조

| 담당 영역 | 데이터 / 페이지 파일 | 이미지 / 첨부 파일 경로 |
| :--- | :--- | :--- |
| **상단 메뉴** | `_data/navigation.yml` | `assets/images/logo.svg` |
| **홈페이지 (소개·모집)** | `pages/home.md` | `assets/images/knu.jpg` |
| **News (홈 캐러셀 + `/news/`)** | `_data/news.yml` | `assets/images/news/` |
| **People (`/people/` + 개인 페이지)** | `_data/people.yml`, `pages/people/*.md` | `assets/people/`, `assets/cv/` |
| **Research (`/research/`)** | `_data/research.yml` | `assets/images/research/` |
| **Publications & Patents** | `_data/publications.yml`, `_data/patents.yml` | `assets/publications/` |
| **Contact (`/contact/`)** | `pages/contact.md` | — |

---

## 1. News 추가하기 (`_data/news.yml`)

`_data/news.yml`의 **맨 위**(최신순)에 블록 1개를 추가합니다. 추가 즉시 **홈페이지 `Latest News` 캐러셀(최신 18건)**, **`/news/` 아카이브**, **카테고리 탭 카운트**, **클릭 상세 모달**이 자동 반영됩니다.

### ① 논문 채택 뉴스
```yaml
- id: sigmod-2028-paper                     # 영문 소문자·하이픈 고유 ID (중복 금지)
  date: "2028-01-15"                        # 정렬용 날짜 (YYYY-MM-DD)
  display_date: "Jan. 15, 2028"             # 화면 표시 날짜
  category: Publication                     # Publication | Award | Service | Talk | People
  title: "One paper is accepted to SIGMOD 2028"
  summary: "One paper is accepted to SIGMOD 2028, a top-tier conference in data management. Congratulations to ..."
  image: /assets/images/news/sigmod2028.png # 새 학회면 공식 로고를 assets/images/news/에 저장
  image_fit: logo                           # logo | logo-dark | cover-frame | cover | portrait
  paper_title: "Full Title of the Paper"
  paper_authors: "Author1*, Author2*, Yeonsu Park†"   # *, † 입력 시 모달에서 자동 위첨자 변환
  paper_venue: "ACM International Conference on Management of Data (SIGMOD), 2028"
  link: /publications/
  link_label: "View Publications"
```

### ② 멤버 합류 / 수상 / PC 위촉 / 초청강연 뉴스
```yaml
- id: gildong-joined-2027
  date: "2027-03-02"
  display_date: "Mar. 2, 2027"
  category: People                          # Award | Service | Talk | People
  title: "Gildong joined our lab as an undergraduate researcher"
  summary: "Gildong joined our laboratory as an undergraduate researcher. Welcome!"
  image: /assets/people/gildong.jpg         # 멤버 사진 경로
  image_fit: portrait                       # 인물 뉴스는 portrait (원형 크롭)
  link: /people/
  link_label: "Meet Our Team"
```

- **`image_fit` 옵션**:
  - `logo`: 흰 배경 중앙 로고 *(학회·기관 로고 기본값)*
  - `logo-dark`: 짙은 네이비(`#002855`) 배경에 밝은 로고
  - `cover-frame`: 저널 표지 액자형
  - `cover`: 꽉 차는 현장/행사 사진
  - `portrait`: 원형 멤버 인물 사진 *(People 뉴스)*
- **이미 저장된 로고 (`assets/images/news/`)**:
  `sigmod2027.png`, `sigmod.png`, `icde2026.png`, `iclr.svg`, `aaai.svg`, `ieee-access.png`, `ieice-tis.jpg`, `dasfaa2027.png`, `knu.svg`, `nrf.svg`, `google-cloud.svg`, `google.svg`, `unist.svg`, `ajou.png`

---

## 2. Publications & Patents 추가하기

### ① 논문 추가 (`_data/publications.yml`)
파일 **맨 위**(최신순)에 아래 블록을 추가합니다. **`/publications/` 연도별 타임라인·탭 카운트**와 **저자 개인 페이지 논문 목록**에 자동 연동됩니다.

```yaml
- title: "Full Title of the Paper"
  author: "First Author<sup>*</sup> and Second Author<sup>*</sup> and Yeonsu Park<sup>†</sup>"
  venue: ACM International Conference on Management of Data
  abbrev: SIGMOD                            # 선택: 약어 (없으면 생략)
  type: international_conference            # international_conference | international_journal | domestic
  badge: "Top DB Conference"                # 선택: Top DB/ML/AI Conference 등 강조 배지 (일반 논문은 생략)
  year: 2028
  file: https://doi.org/10.xxxx/xxxxx       # 선택: DOI URL 또는 assets/publications/ 내 PDF명(.pdf 제외)
  slides: "2028-sigmod-slides"              # 선택: assets/publications/2028-sigmod-slides.pdf
  code: https://github.com/knu-bigdata/repo # 선택: GitHub 저장소 URL
```

- **작성 규칙**:
  - `author`의 저자 구분은 반드시 **` and `** 를 사용합니다 *(화면에는 `, `로 표시되며 `_data/people.yml`에 등록된 멤버 이름이 자동 **볼드체**로 강조됩니다)*.
  - 공동 1저자는 `<sup>*</sup>`, 교신저자는 `<sup>†</sup>`로 표기합니다.

### ② 특허 추가 (`_data/patents.yml`)
```yaml
- title: "PATENT TITLE IN ENGLISH"
  author: "Yeonsu Park and Co-Inventor"
  type: "Korean Patent"
  status: "Filed"                           # Filed | Granted
  application_no: "10-2027-0000000"
  filed_date: "Mar. 2027"
  year: 2027
  # grant_date: "Jan. 2028"                 # 등록 완료 시 주석 해제
```

---

## 3. People 멤버 추가 · 개인 페이지 생성 · 졸업 처리

### ① 새 멤버 추가 (`_data/people.yml`)
1. 정면 인물 사진을 `assets/people/이름.jpg` *(권장: 500×500 이상, 얼굴 위쪽 여백이 있는 증명/프로필 사진)* 에 저장합니다.
2. `_data/people.yml`의 해당 그룹(`Faculty`, `Graduate Students`, `Undergraduate Researchers`)에 블록 1개를 추가합니다.

```yaml
- name: Gildong Hong
  role: Integrated M.S./Ph.D.               # Integrated M.S./Ph.D. | Integrated B.S./M.S. | M.S. Student | Ph.D. Student | Undergraduate Researcher
  since: Spring 2027                        # 선택: 합류/입학 학기
  image: assets/people/gildong.jpg          # 앞에 슬래시(/) 없이 assets/... 로 작성
  photo_pos: "50% 18%"                      # 선택: 스쿼클 박스 내 얼굴 세로 위치 보정 (기본 50% 25%, 클로즈업은 50% 8%)
  # photo_scale: "1.04"                     # 선택: 스캔 사진 테두리 미세 여백 제거가 필요할 때만 사용
  email: gildong.hong@kangwon.ac.kr         # 표준 형식: firstname.lastname@kangwon.ac.kr
  site: /people/gildonghong/                # 선택: 개인 페이지가 있을 때만 작성
  linkedin: https://www.linkedin.com/in/... # 선택
  github: https://github.com/...            # 선택
  scholar: https://scholar.google.com/...   # 선택
```

### ② 멤버 개인 페이지 생성 (`pages/people/gildonghong.md`)
기존 학생 페이지([pages/people/wooseokjung.md](pages/people/wooseokjung.md))를 복사해 아래 3곳만 수정하면 됩니다.

1. 상단 Front Matter의 `permalink`와 `title` 변경 (`title`이 `_data/publications.yml`의 저자 이름과 정확히 일치해야 논문 목록이 자동 필터링됩니다!):
   ```yaml
   ---
   layout: person_page
   permalink: /people/gildonghong/
   title: Gildong Hong
   ---
   ```
2. 본문 `Publications` 섹션의 `{% include person_publications.html %}` 는 **그대로 유지**합니다 *(자동으로 본인 논문만 불러옵니다)*.
3. CV PDF는 `assets/cv/cv-gildonghong.pdf`에 저장하고 개인 페이지 상단 링크에 연결합니다.
4. `_data/people.yml`의 해당 멤버 항목에 `site: /people/gildonghong/`을 추가합니다.

### ③ 진학 / 졸업 / 이동 처리 (`_data/people.yml`)
- **학부연구생 → 대학원생 진학**: 해당 멤버 블록을 `Undergraduate Researchers:`에서 `Graduate Students:`로 옮기고 `role`과 `since`만 수정합니다.
- **졸업 / 연구실 이동**: 해당 멤버를 현재 섹션에서 제거하고 맨 아래 **`FormerMembers:`** 에 이름만 남겨 둡니다.
  ```yaml
  FormerMembers:
  - name: Jeongmin Kim
  - name: Gildong Hong
  ```
  - `FormerMembers`에 이름이 남아 있으면 `/people/` 화면에는 표시되지 않지만, `/publications/` 및 `/research/` 논문 저자 목록에서는 **연구실 소속 저자 볼드 처리가 계속 유지**됩니다.

---

## 4. Research 대표 논문 추가하기 (`_data/research.yml`)

> **보안 원칙**: `/research/`에는 **채택·출판이 확정되어 `_data/publications.yml`에 등재된 논문**만 올립니다. 심사 중(under-review)이거나 미발표 연구의 아이디어·시스템명·Figure는 노출하지 않습니다.

1. 논문 PDF에서 핵심 Figure 1장을 여백이 균형 잡히도록 크롭한 뒤, `assets/images/research/이름.webp` *(무손실 WebP 권장)* 로 저장합니다.
   - PNG를 **화질 저하 0% 무손실 WebP**로 변환하는 명령어 *(용량 약 50~65% 절감)*:
     ```bash
     python3 -c 'from PIL import Image; Image.open("fig.png").save("assets/images/research/fig.webp", "WEBP", lossless=True, method=6, quality=100)'
     ```
2. `_data/research.yml`에서 해당하는 Thrust (`id: data-systems` 또는 `id: data-intelligence`)의 **`spotlights:` 맨 위**에 블록 1개를 추가합니다.

```yaml
      - id: short-key
        short_name: "SystemName"
        venue_short: "SIGMOD 2028"
        badge: "Top DB Conference"
        title: "Full Title of the Paper"
        authors: "First Author<sup>*</sup>, Second Author<sup>*</sup>, Yeonsu Park<sup>†</sup>"
        venue_full: "ACM International Conference on Management of Data (SIGMOD), 2028"
        image: "/assets/images/research/system-arch.webp"
        figure_label: "Fig. 1 · SIGMOD 2028"
        figure_caption: "One-sentence explanation of the figure."
        challenge: "1–2 plain sentences describing the problem."
        key_idea: "1–2 plain sentences describing the core algorithm."
        metrics:
          - value: "4.2×"
            label: "End-to-end speedup"
          - value: "Metric 2"
            label: "Short explanation"
          - value: "Metric 3"
            label: "Short explanation"
        tags:
          - "Keyword 1"
          - "Keyword 2"
          - "Keyword 3"
        links:                              # 아직 링크가 없으면 links 블록 전체 생략 가능
          paper: "https://doi.org/..."
          slides: "/assets/publications/..."
          code: "https://github.com/..."
```

- 추가 즉시 `/research/` 카드, 상단 Thrust 필터 탭 카운트, 멤버 이름 볼드 처리, 클릭 시 고해상도 확대 모달이 자동 연동됩니다 *(문장은 em-dash `—` 없이 명료하고 읽기 쉬운 영어로 작성합니다)*.

---

## 5. 로컬 프리뷰 및 Git 배포 가이드

### 로컬 서버로 미리보기 (선택)
```bash
bundle exec jekyll serve --host 0.0.0.0 --port 4000
```
- PC 확인: `http://localhost:4000/`
- 같은 Wi-Fi 모바일 확인: `http://<맥북-내부-IP>:4000/`
- **주의**: 레포지토리에 포함된 `vendor/` 폴더는 절대 수정하거나 삭제하지 마세요.

### 커밋 & 푸시 (배포)
macOS의 `.DS_Store`나 임시 `Gemfile.lock`이 섞여 올라가지 않도록 **`git add .` 대신 수정한 파일만 명시**해서 커밋합니다:

```bash
git status --short
git add _data/publications.yml _data/news.yml assets/images/news/새로고.png
git commit -m "Add SIGMOD 2028 paper and news"
git push origin main
```

푸시 후 약 **1~2분 뒤** GitHub Pages 빌드가 완료되어 `https://bigdata.kangwon.ac.kr`에 자동 반영됩니다 *(CSS와 로고에 빌드 타임스탬프 쿼리 `?v=...`가 적용되어 있어 캐시 꼬임 없이 즉시 반영됩니다)*.
