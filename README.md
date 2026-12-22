# Rotten Potatoes (310-2205 วิศวกรรมซอฟต์แวร์ 2/2569)

![ci](https://github.com/acethitiphong-dev/Assigment_1-6810301034-6810301022/actions/workflows/ci.yml/badge.svg)

repository: https://github.com/acethitiphong-dev/Assigment_1-6810301034-6810301022

ทีม: Assingment_1-6810301034-6810301022
คู่ที่เขียน README นี้: `acethitiphong-dev` (นักศึกษา A) และ `ParisonBoomkein` (นักศึกษา B)
board ของทีม:https://cdti-team-t22g0v2t.atlassian.net/jira/software/projects/RP/boards/5?filter=&groupBy=none

แคตตาล็อกภาพยนตร์สำหรับผู้ปกครองที่อยากเลือกหนังที่เหมาะกับครอบครัว เห็นเฉพาะหนังที่มี rating ที่เลือก
และเรียงหนังใหม่ก่อน วิสัยทัศน์และหลักฐานจากลูกค้าอยู่ใน `docs/vision.md` และ `docs/intent/movie-filter.md`

## สรุปงาน (Summary)

| ช่วง | งานที่ทำ | หลักฐานใน repo |
|---|---|---|
| L1 | ตั้งค่าเครื่องมือ, Maven build, CI บน GitHub Actions | `.github/workflows/ci.yml` |
| L2 | โมเดล `Movie` และ `Moviegoer` ผ่าน pull request ที่ review กันเอง | `docs/L2.md` |
| L3 | intent, story card ที่ customer proxy ยืนยัน, Lo-Fi, Cucumber scenario (`movie_filter`, `movie_sort`) | `docs/L3.md`, `docs/lofi/`, `src/test/resources/features/` |
| L4 | `ReleasePolicy`, kata `StringCalculator`, test แบบ parameterized, JaCoCo gate | `docs/L4.md`, `docs/ai/` |
| Assignment #1 (A1) | เขียน `findByRating` ตาม contract 5 ข้อ และแก้ draft ของอาจารย์ที่ผิด 3 ข้อ | `docs/A1.md`, pull request #1 (merged) |
| งานกลุ่มครั้งที่ 1 | story เพิ่มอีก 3 เรื่อง, Lo-Fi 2 ภาพ, board, ตารางความเสี่ยง | `docs/ai/backlog-draft.md`, `docs/lofi/`, ตารางด้านล่าง |

### ผลของ A1

- contract ถูก commit ก่อนโค้ด: `MovieCatalog.findByRating(Rating)` คืนเฉพาะหนังที่มี rating นั้น เรียงตามลำดับ
  ใน catalogue แก้ไขไม่ได้ คืนลิสต์ว่างเมื่อไม่มี และโยน `NullPointerException` ที่ข้อความมีคำว่า `rating` เมื่อได้ `null`
- A เขียน test 4 ข้อจาก contract โดย 3 ข้อแดงบน draft ของอาจารย์ (list แก้ไขได้, ไม่ปฏิเสธ `null`, เรียงตามชื่อ)
- B เขียนเมธอดเอง (`Objects.requireNonNull` + `stream().filter(...).toList()`) แล้วทดสอบด้วย mutant:
  ลบบรรทัด `requireNonNull` แล้ว `findByRatingRejectsNull` ล้ม คืนบรรทัดแล้วเขียว
- pull request: https://github.com/acethitiphong-dev/Assigment_1-6810301034-6810301022/pull/1
  (B เปิด, A approve, merge ด้วย merge commit)

## หลักฐานตามเกณฑ์ (Evidence map)

| เกณฑ์ | หลักฐาน |
|---|---|
| 1 หลักฐานจากลูกค้าและ vision | `docs/intent/movie-filter.md`, `docs/vision.md`, บัตร story ที่ลูกค้ายืนยัน `docs/lofi/rp-stories.jpg` |
| 2 story 6 เรื่อง  ผ่าน SMART มี points และลำดับ | board ของทีมบน Jira (ลิงก์ด้านบน) และตาราง story ด้านล่าง |
| 3 Lo-Fi storyboard อย่างน้อย 3 story | `docs/lofi/rp-filter.jpg`, `docs/lofi/story-show-all.jpg`, `docs/lofi/story-unrated-movies.jpg` |
| 4 feature อย่างน้อย 3 ไฟล์ มี happy และ sad รันใน CI | `src/test/resources/features/movie_filter.feature`, `movie_sort.feature`, `movie_unrated.feature` |
| 5 repository, CI badge, README, board, ตารางความเสี่ยง | badge และแท็บ Actions ของ repository นี้, ไฟล์นี้, board ของทีม, ตารางความเสี่ยงด้านล่าง |
| 6 สรุปงานและอ้างอิง 2 แหล่งขึ้นไป | หัวข้อสรุปงานและอ้างอิงในไฟล์นี้ |

## Story ของทีม (6 เรื่อง)

| Story | บทบาท | points | priority | สถานะ | ที่มา |
|---|---|---|---|---|---|
| Filter movies by rating | concerned parent | 3 | High | Accepted | บัตรที่ customer proxy ยืนยัน 30/11/69; Accepted โดย acethitiphong-dev 2026-12-19 |
| Sort movies, newest first | moviegoer | 2 | High | Accepted | บัตรที่ customer proxy ยืนยัน 30/11/69; Accepted โดย acethitiphong-dev 2026-12-19 |
| Show all movies | moviegoer | 1 | Medium | Backlog | ร่างโดย AI แก้โดย ParisonBoomkein; ยืนยันโดย acethitiphong-dev 2026-12-19 |
| Movies before 1 November 1968 have no rating | concerned parent | 2 | Medium | Backlog | ร่างโดย AI (intent ไม่ได้ขอ); ยืนยันโดย acethitiphong-dev 2026-12-19 |
| Choose several ratings at once | concerned parent | 3 | Low | Backlog | open question ของ intent; ยืนยันโดย acethitiphong-dev 2026-12-19 |
| Search movies by title | moviegoer | 2 | Medium | Backlog | ร่างโดย AI แก้โดย ParisonBoomkein; ยืนยันโดย acethitiphong-dev 2026-12-19 |


points ของ story 3 ถึง 6 เป็นค่าประมาณจากร่าง ทีมประเมินใหม่ใน requirements clinic

### Velocity

Iteration 0: velocity = 5 points (3 + 2)
customer proxy: `acethitiphong-dev`, 2026-12-19 (ยืนยันแล้ว)

## ตารางความเสี่ยง (Risk table)

exposure = โอกาส × ผลกระทบ (ผลกระทบ 1 เล็กน้อย, 2 พอรับได้, 3 ร้ายแรง, 4 หายนะ) เรียงจากมากไปน้อย
ความเสี่ยงที่อยู่เหนือเส้นตัด (exposure ตั้งแต่ 0.9) ต้องมีแผน RMMM
(Risk Mitigation, Monitoring and Management)

| # | ความเสี่ยง | โอกาส | ผลกระทบ | exposure |
|---|---|---|---|---|
| 1 | รับร่างจาก AI (story, test) โดยไม่อ่านและไม่ตรวจ | 50% | 3 | 1.5 |
| 2 | customer proxy (A) ไม่ว่าง หรือยืนยันโดยไม่ได้อ่านจริง | 40% | 3 | 1.2 |
| 3 | ทำงานคนละเครื่อง ลืม push/pull งานชนกันหรือหาย | 50% | 2 | 1.0 |
| 4 | สมาชิกคนใดคนหนึ่งไม่ว่างใกล้วันส่ง (ทีมมี 2 คน) | 30% | 3 | 0.9 |
| - | **เส้นตัด (cut-off): ด้านล่างยอมรับความเสี่ยงและเฝ้าดู** | | | |
| 5 | story ไม่ผ่าน SMART หรือใหญ่เกิน 5 points | 40% | 2 | 0.8 |
| 6 | build พังเพราะ JDK หรือ Maven ไม่ตรงเวอร์ชัน (ต้อง JDK 25) | 20% | 3 | 0.6 |
| 7 | เปิดเผยการใช้ AI ไม่ครบ (กฎ R1) | 20% | 3 | 0.6 |
| 8 | Checkstyle เตือนมากจากโค้ดฐาน | 20% | 1 | 0.2 |

### แผน RMMM ของความเสี่ยงเหนือเส้นตัด

| # | Mitigation (ลดโอกาส) | Monitoring (เฝ้าดู) | Management (ถ้าเกิดขึ้น) |
|---|---|---|---|
| 1 | เขียน test จาก contract ก่อน, อ่านร่างทุกบรรทัด, ตรวจด้วย mutant | PR ต้องมีผู้ตรวจที่ไม่ใช่คนเขียน, ดู diff ก่อน approve | revert commit, เขียนใหม่เอง, บันทึกใน `docs/AI_LOG.md` |
| 2 | นัดเวลายืนยัน story ล่วงหน้า, proxy ต้องเขียนวันที่ยืนยันเอง | ดู board ทุกสัปดาห์ว่ามี story ค้างช่อง Delivered | story ที่ยังไม่ยืนยันอยู่ช่อง Delivered ไม่นับ velocity |
| 3 | `git pull` ก่อนเริ่ม, push ทุกครั้งที่ส่งต่อ | `git log origin/main` ก่อนทำขั้นต่อไป | merge หรือ rebase บน branch ตัวเอง ห้าม `--force` |
| 4 | แบ่งงานตามบทบาท, อัปเดต board ทุกครั้ง | ตรวจ board ก่อนส่งสัปดาห์ละครั้ง | อีกคนรับงานต่อจาก board และ README |


## วิธี build

ต้องใช้ JDK 25 (ตรวจด้วย `java -version`)

```bash
./mvnw -B verify      # macOS / Linux
mvnw.cmd -B verify    # Windows
```

ต้องจบด้วย `BUILD SUCCESS`

## โครงสร้าง

```
.github/workflows/ci.yml          CI: build + test + coverage ทุกครั้งที่ push
.github/pull_request_template.md  แม่แบบ PR พร้อมช่องตรวจกฎ R1
docs/A1.md                        รายงาน A1 (contract, critique, mutant, reflection)
docs/AI_LOG.md                    บันทึกการใช้ AI
docs/L1.md ... docs/L4.md         ใบงานของแต่ละ Lab
docs/vision.md                    วิสัยทัศน์ของผลิตภัณฑ์
docs/intent/                      intent จากคำของลูกค้า
docs/lofi/                        บัตร story และ Lo-Fi storyboard
docs/ai/                          prompt, ร่างจาก AI และผลการตรวจ
src/main/java/.../domain/         Movie, Moviegoer, Rating, ReleasePolicy, MovieCatalog
src/main/java/.../kata/           StringCalculator
src/test/resources/features/      Cucumber scenario
pom.xml                           Java 25, Spring Boot 4.1.2, JaCoCo, Checkstyle (google_checks)
```


## หลักฐานบอร์ด Jira

บอร์ด: https://cdti-team-t22g0v2t.atlassian.net/jira/software/projects/RP/boards/5

บอร์ดนี้บันทึกย้อนหลังเมื่อ 2026-12-20 ถึง 2026-12-22 ตามสถานะจริงของ repository (Story 1-2 Accepted, Story 3-6 Backlog)

| ขั้น | สถานะบอร์ด | รูป |
|---|---|---|
| 1 | Story ทั้ง 6 เรื่องอยู่ Icebox | ![icebox](docs/evidence/01-board-icebox.png) |
| 2 | customer proxy ย้ายทั้ง 6 เรื่องเป็น Backlog | ![backlog](docs/evidence/02-board-backlog.png) |
| 3 | Story 1-2 อยู่ Started | ![started](docs/evidence/03a-board-started.png) |
| 4 | Story 1-2 อยู่ Finished | ![finished](docs/evidence/03b-board-finished.png) |
| 5 | Story 1-2 อยู่ Delivered | ![delivered](docs/evidence/03c-board-delivered.png) |
| 6 | customer proxy ย้าย Story 1-2 เป็น Accepted (5 points) | ![accepted](docs/evidence/04-board-accepted.png) |
| 7 | บอร์ดรวม Story และงานที่ทำแล้ว | ![final](docs/evidence/05-board-final.png) |


## อ้างอิง (References)

1. Google Java Style Guide, https://google.github.io/styleguide/javaguide.html
   (กติกาของ Checkstyle `google_checks.xml` และ google-java-format ที่ใช้จัดรูปแบบโค้ด)
2.  Git. (2026). Git documentation: git-interpret-trailers (last updated in Git 2.56.0). Retrieved November 27, 2026,
    from https://git-scm.com/docs/git-interpret-trailers
    (ใช้อธิบายรูปแบบ trailer `AI-assisted:` ที่ทีมใส่ท้ายข้อความ commit ตามกฎ R1)
3. Cucumber. (2026). Cucumber documentation: Behaviour-Driven Development; Gherkin reference; Cucumber
   reference. Retrieved November 16, 2026, from https://cucumber.io/docs/bdd/,
   https://cucumber.io/docs/gherkin/reference/ and https://cucumber.io/docs/cucumber/api/
   (ใช้เป็นหลักการเขียนไฟล์ `.feature` แบบ Given / When / Then)

## การใช้ AI (AI use, rule R1)

เครื่องมือ: Claude (Anthropic) ทุกครั้งที่ใช้มีบรรทัด `AI-assisted:` ใน commit และแถวใน `docs/AI_LOG.md`

| งาน | AI ทำอะไร | ทีมทำอะไรเอง |
|---|---|---|
| L3 | ร่างของ lab kit (Claude Haiku 5.5) ใน `docs/ai/l3-draft.md` ตรวจแล้ว แก้ 2 ตัด 2 เก็บ 1 | เขียน intent, บัตร story, Lo-Fi, scenario และ step definitions เอง |
| L4 | ร่าง test case ที่ตรวจแล้ว, อธิบายขั้นตอน, ช่วยอ่านข้อความผิดพลาด, ให้โครงโค้ด kata บางส่วน (รายละเอียดใน `docs/L4.md`) | ตรวจทุกแถว พิมพ์ test รัน และ commit เอง |
| A1 | แนะนำขั้นตอน, ใบ้การเขียน test, ร่างข้อความ Javadoc ของ 7 declaration, ตรวจ commit trailer | A เขียน test 4 ข้อ, B เขียนเมธอดและหา mutant เอง, ทั้งคู่เขียน `docs/A1.md` |
| งานกลุ่มครั้งที่ 1 | Claude ร่าง story 3 เรื่อง, vision, Lo-Fi 2 ภาพ, ข้อความใน README และ `docs/L3.md` (`docs/ai/backlog-*`) | อ่านเทียบ intent และกฎของโดเมน, ตรวจใน `docs/ai/backlog-review.md`, ให้ customer proxy ยืนยัน |

ไม่ได้ให้ AI เขียนเมธอด `findByRating`, step definitions หรือ test ใน A1 และงาน L3
draft ของอาจารย์ถูกปฏิเสธส่วนเมธอด เก็บไว้เฉพาะ test 1 ข้อและแนวคิด `@see`

## ที่มาของเครื่องมือ

ทุกรายการดาวน์โหลดจากผู้พัฒนาโดยตรงผ่าน HTTPS (checked 6 Nov 2026)

| เครื่องมือ | ผู้ดูแล | แหล่ง |
|---|---|---|
| JDK 25 Eclipse Temurin | Eclipse Adoptium | adoptium.net |
| Git | Git project, Git for Windows | git-scm.com |
| IntelliJ IDEA | JetBrains | jetbrains.com/idea |
| Apache Maven 3.9.11 | Apache Software Foundation | `mvnw` ดาวน์โหลดจาก repo.maven.apache.org และตรวจ SHA-256 ใน `.mvn/wrapper/maven-wrapper.properties` |
| Spring Boot 4.1.2, JUnit 6.0.3, AssertJ 3.27.7, Mockito 5.23.0, JaCoCo 0.8.14, maven-checkstyle-plugin 3.6.0 | Spring team (Broadcom), JUnit, AssertJ, Mockito, EclEmma, Apache Maven, Checkstyle | Maven Central (เวอร์ชันจาก Spring Boot BOM) |
| GitHub Actions `actions/checkout@v7`, `actions/setup-java@v6`, `actions/upload-artifact@v7` | GitHub | github.com/actions |
| google-java-format (ปลั๊กอิน IntelliJ) | Google | github.com/google/google-java-format |

ถ้าเพิ่ม dependency ใหม่ ให้ตรวจผู้ดูแลและแหล่งแบบเดียวกัน แล้วบันทึกใน `docs/`
