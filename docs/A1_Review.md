# รีวิวงาน A1 และงานกลุ่มครั้งที่ 1

- **ทีมที่ตรวจ:** [Beamkungkub/Assigment_1-6810301001-6810301015](https://github.com/Beamkungkub/Assigment_1-6810301001-6810301015) (`Beamkungkub` และ `Patiphanraksadi`)
- **งานที่ถูกตรวจ:** [acethitiphong-dev/Assingment_1-6810301034-6810301022](https://github.com/acethitiphong-dev/Assingment_1-6810301034-6810301022) (`acethitiphong-dev` = A และ `ParisonBoomkein` = B)
- **วันที่ตรวจ:** 2026-12-22
- **ขอบเขตที่ตรวจ:** `README.md` (รวมภาพบอร์ด Jira), `docs/AI_LOG.md` (commit `28d4138`), `docs/A1.md`, หน้า Pull requests (`#1`–`#4`), commit สัญญา `3fb0bd0`, รายละเอียด PR `#1` (`Conversation` และ `Commits` รวม `e656af2`), และไฟล์ `.feature` ทั้ง 3 ไฟล์ (`movie_filter`, `movie_sort`, `movie_unrated`)
- **ส่วนที่ยังไม่ได้เปิดดูโดยตรง:** `docs/vision.md`, `docs/intent/movie-filter.md`, ไฟล์ภาพใน `docs/lofi/`, `docs/ai/*`, `docs/L3.md`, `docs/L4.md`, `MovieSteps.java`, `MovieCatalogTest.java`, `pom.xml`, `.github/workflows/ci.yml`, แท็บ `Actions`, และลิงก์ Jira board จริง

## สรุปสั้น ๆ

งาน **A1** ทำได้ครบถ้วนและมีหลักฐานขั้นตอนชัดเจนมาก ทั้ง commit สัญญาก่อนโค้ดจริง เทสต์แดงบนร่างจริงบน CI (`✕ 0/1`) การทดลอง mutant `AI-assisted:` trailer และการถาม–ตอบรีวิวเชิงเทสต์/โค้ดใน PR `#1` ส่วน **งานกลุ่มครั้งที่ 1** วางโครงสร้าง `README.md`, ตารางความเสี่ยง + แผน RMMM, อ้างอิง 3 แหล่ง และไฟล์ `.feature` ทั้ง 3 ไฟล์ได้ดีมาก จุดที่ควรรีบปรับหลัก ๆ คือ **ความสอดคล้องของข้อมูลข้ามไฟล์** (`README.md` vs `docs/AI_LOG.md` vs `docs/A1.md`), **แถวที่ขาดใน `docs/AI_LOG.md`**, **การ merge PR `#4` โดยไม่มีการ Approve**, และ **happy path ที่ขาดใน `movie_sort.feature`**

## ผลตรวจงาน A1

| หัวข้อที่ตรวจ | ผล | ที่เห็น |
|---|---|---|
| เขียนสัญญาของเมธอดก่อนเขียนโค้ด | ผ่าน | commit `3fb0bd0` (`acethitiphong-dev`, parent `1ed3fc5`, CI `✓ 1/1`) แก้เฉพาะ `MovieCatalog.java` (`+27 -1`) เป็น Javadoc สัญญา 5 ข้อและ stub โยน `UnsupportedOperationException` |
| วางร่างแยก commit และรันเทสต์จากสัญญาให้เห็นแดง | ผ่าน | `651ab87` (Dec 9, `ParisonBoomkein`, `✓ 1/1`) วางร่าง → `41a7733` (Dec 9, `acethitiphong-dev`, `✕ 0/1`) เทสต์ 4 ข้อ แดง 3 ข้อ (`findByRatingKeepsCatalogueOrder`, `findByRatingResultIsUnmodifiable`, `findByRatingRejectsNull`) |
| หาข้อบกพร่องของร่างอย่างน้อย 3 ข้อ | ผ่านดีมาก | พบ 6 ข้อใน `docs/A1.md` พร้อมเลขบรรทัด ข้อสัญญา และแยกชัดว่าข้อใดเทสต์จับได้หรือพบจากการอ่าน |
| ทดลองใส่ mutant | ผ่าน | ลบ `Objects.requireNonNull(rating, "rating");` แล้ว `findByRatingRejectsNull` แดง 1 ข้อ (`Tests run: 11, Failures: 1`) คืนบรรทัดแล้วเขียว (`Failures: 0`) |
| โค้ดที่แก้ตรงตามสัญญาและการเก็บข้อเสนอ | ผ่านดีมาก | ใช้ `Objects.requireNonNull` + `stream().filter(movie -> movie.rating() == rating).toList()` เก็บ `@see` โยง `byRating` และ `findByRating` พร้อมเหตุผลชัดเจน |
| Reflection | ผ่านดีมาก | อธิบายใน 3 ประโยคชัดเจนว่าทำไมเทสต์เรตติ้ง `R` ของร่างถึงเขียว และสรุปหลักการแยกผู้เขียนเทสต์ออกจากผู้เขียนโค้ดได้ดี |
| ชื่อผู้ commit และ `AI-assisted:` trailer | ผ่าน (ควรแก้ใน `A1.md`) | commit `e656af2` (Dec 13) เป็น `ParisonBoomkein` (`✓ 2/2`) มี `AI-assisted: Claude - step guidance, hints and Javadoc text - verified by 4 tests, mutant caught` แต่ใน `docs/A1.md` ยังแปะประโยคคำสั่งแทนผลลัพธ์จริง และไม่ระบุรุ่นโมเดล Claude |
| Pull Request `#1` และการรีวิวโค้ด | ผ่านดีมาก | `ParisonBoomkein` เปิด `a1/find-by-rating` → `acethitiphong-dev` Approve และถามหน้าที่ `.toList()` → `ParisonBoomkein` ตอบถูกต้องครบทั้งสัญญาข้อ 2 และ 3 → CI `2/2` → merge commit `6716253` และลบ branch แล้ว |
| บันทึกการใช้ AI ใน `docs/AI_LOG.md` (แถว A1) | ควรแก้ | ลงวันที่แค่ `2026-12-13` ทั้งที่วางร่างและวิจารณ์ตั้งแต่ `2026-12-09` (`651ab87`, `41a7733`), รวม `Claude` กับร่างอาจารย์ไว้แถวเดียวกัน และไม่ระบุรุ่นโมเดล Claude |

## ผลตรวจงานกลุ่มครั้งที่ 1 (ตามเกณฑ์ 6 ข้อ + กระบวนการ PR)

| เกณฑ์ | ผล | ที่เห็นและข้อสังเกต |
|---|---|---|
| 1 หลักฐานจากลูกค้าและ vision | ผ่าน (รอเช็กไฟล์จริง) | อ้างอิง `docs/vision.md`, `docs/intent/movie-filter.md` และ `docs/lofi/rp-stories.jpg` ครบใน Evidence map |
| 2 Story 6 เรื่อง แบบ SMART มี points และลำดับ | ผ่านบางส่วน | ครบ 6 เรื่อง มีบทบาท, points, priority, สถานะ และ Velocity Iteration 0 = `5 points (3 + 2)` แต่ยังไม่แสดงประโยค User Story เต็ม (`As a... I want... so that...`), Priority `Medium` ซ้ำ 3 เรื่องโดยไม่มีเลขลำดับ และ Story 4 เขียนเหมือนกฎโดเมนมากกว่ามุมมองผู้ใช้ |
| 3 Lo-Fi อย่างน้อย 3 story | ผ่าน (รอเช็กภาพจริง) | อ้างอิงครบ 3 ไฟล์ (`rp-filter.jpg`, `story-show-all.jpg`, `story-unrated-movies.jpg`) |
| 4 Feature อย่างน้อย 3 ไฟล์ มี happy/sad รันใน CI | ผ่านดีมาก (มีจุดเติม) | มีครบ 3 ไฟล์ (รวม 7 scenarios) และ CI badge ขึ้น `ci passing` แต่ `movie_sort.feature` ยังขาด happy path สำหรับ `alphabetically` และ `movie_unrated.feature` ยังไม่มี boundary test รอบ `1 November 1968` |
| 5 README, badge, บอร์ด Jira, ตารางความเสี่ยง | ผ่านดีมาก (มีจุดเก็บตก) | README จัดระเบียบดีมาก มี Evidence map, ภาพลำดับบอร์ด `Icebox` → `Accepted` (แจ้งตรง ๆ ว่าบันทึกย้อนหลัง), ตารางความเสี่ยง 8 ข้อคำนวณ `exposure` ถูกทุกแถว และมีแผน RMMM ครบ 4 ข้อเหนือเส้นตัด (`>= 0.9`) แต่พบ PR `#4` merge โดยไม่มี `Approved` |
| 6 สรุปงานและอ้างอิง 2 แหล่งขึ้นไป | ผ่านดีมาก | มีตารางสรุปงานครบทุกช่วง และอ้างอิงเอกสารทางการ 3 รายการ (Google Java Style Guide, Git `git-interpret-trailers`, Cucumber) พร้อมวันที่สืบค้น |
| `docs/AI_LOG.md` และความโปร่งใสในการใช้ AI | ควรแก้ | บันทึกงานกลุ่มละเอียดมากและยอมรับข้อจำกัดตรง ๆ (เช่น ป้าย `"Not rated"` ยังไม่ถูกทดสอบ) แต่ขาดแถวของ L3/L4 และมีจุดขัดกับ `README.md` หลายจุด |

## สิ่งที่ดี (What went well)

- **หลักฐานกระบวนการ A1 แน่นและตรวจซ้ำได้จริง:** แยก commit สัญญา (`3fb0bd0`) → ร่าง (`651ab87`) → เทสต์แดงบน CI (`41a7733`, `✕ 0/1`) → ฉบับแก้เขียว (`e656af2`, `✓ 2/2`) ครบถ้วน และมี `AI-assisted:` trailer ใน commit ฉบับแก้
- **คุณภาพการรีวิวใน PR `#1` ดีมาก:** `acethitiphong-dev` ถามคำถามเชิงเทคนิคเรื่อง `.toList()` จริงก่อน Approve และ `ParisonBoomkein` ตอบแยกประเด็นระหว่าง unmodifiable list (`.toList()`) กับลำดับ catalogue (ไม่มี `.sorted()`) ได้แม่นยำ
- **การบริหารความเสี่ยงเป็นระบบ:** คำนวณ `exposure` ถูกต้องทุกข้อ กำหนดเส้นตัด `0.9` และวางแผน RMMM ครบ 4 ข้อที่อยู่เหนือเส้นตัด รวมถึงความเสี่ยงจากการพึ่งพา `customer proxy (A)` ในทีม 2 คน
- **โปร่งใสต่อข้อจำกัดจริง:** เปิดเผยตรง ๆ ว่าบอร์ด Jira บันทึกย้อนหลัง (`2026-12-20` ถึง `2026-12-22`), points ของ Story 3–6 เป็นค่าประมาณ และป้าย `"Not rated"` ของ Story 4 ยังไม่ถูกทดสอบ
- **ไฟล์ `.feature` ครบ 3 ไฟล์และใช้ `As a / So that / I want` สม่ำเสมอ:** `movie_filter.feature` ใช้ `Background:` ได้ดี และ `movie_unrated.feature` แปลงกฎหนังก่อนปี 1968 เป็นคุณค่าต่อผู้ปกครองได้ชัดเจน

## สิ่งที่ควรแก้ (เรียงตามลำดับความสำคัญ)

1. **ปฏิบัติตามแผน RMMM ข้อ 1 ในกระบวนการ PR (`PR #4`):** `PR #4` (`docs: add AI_LOG row for Jira board evidence`) ถูก `ParisonBoomkein` เปิดและกด merge เองโดยไม่มี `Approved` ซึ่งขัดกับแผน RMMM ข้อ 1 ที่ระบุว่า *"PR ต้องมีผู้ตรวจที่ไม่ใช่คนเขียน, ดู diff ก่อน approve"* และในรอบถัดไปควรสลับบทบาทการเปิด PR (ตอนนี้ `ParisonBoomkein` เปิดครบทั้ง 4 PR) รวมถึงติ๊ก checklist PR template ให้ครบ (`PR #2` ไม่ขึ้นจำนวน `tasks done`)
2. **เติมแถวที่ขาดและแก้ช่วงวันที่ใน `docs/AI_LOG.md`:**
   - เพิ่มแถวของ **L3** (`docs/ai/l3-draft.md`) และ **L4** (`docs/L4.md`) ให้ตรงกับที่ `README.md` ระบุว่าทุกครั้งที่ใช้ AI จะมีแถวใน `AI_LOG.md`
   - ปรับวันที่แถว A1 จาก `2026-12-13` เป็น `2026-12-09 to 2026-12-13` ให้ครอบคลุม `651ab87` และ `41a7733`
   - แยกแถว A1 ระหว่างร่างตัวอย่างอาจารย์ (`1.2_sample_draft_reply.md`) กับ `Claude` และระบุรุ่นโมเดล Claude ให้ครบทุกแถว (รวมถึงใน commit trailer)
   - ตรวจนับยอด `kept 1, edited 8, cut 0` เทียบกับ `docs/ai/backlog-review.md` และระบุสถานะการเก็บไฟล์ `stories.csv` / `plan_tasks.csv`
3. **แก้ข้อความที่ขัดกันระหว่าง `README.md` กับ `docs/AI_LOG.md`:**
   - ท้ายตาราง `การใช้ AI` ใน README แก้คำว่า `"งาน L3 draft ของอาจารย์"` เป็น **`A1`**
   - ปรับจำนวน Story ที่ AI ร่างให้ตรงกัน (`README.md` เขียน 3 เรื่อง vs `AI_LOG.md` เขียน 4 เรื่องคือ Story 3–6)
   - เพิ่มการเปิดเผย `1 Given step in MovieSteps.java` ในแถว `งานกลุ่มครั้งที่ 1` ของตาราง `การใช้ AI` ใน README
   - เติม `docs/evidence/` ในหัวข้อ `โครงสร้าง` และเติม **Cucumber** ในตาราง `ที่มาของเครื่องมือ`
4. **อัปเดต `docs/A1.md` ให้ตรวจซ้ำได้จบในไฟล์เดียว:**
   - แทนที่ประโยคคำสั่งในแถว `Your name on the commit` ด้วยผลลัพธ์จริงจาก `git log -1 --format="%h%nAuthor: %an <%ae>%n%(trailers)"` ของ commit `e656af2` (เพราะ `--format="%(trailers)"` อย่างเดียวไม่แสดง `Author:`)
   - ใส่ผล `./mvnw -B verify` (`BUILD SUCCESS` + Checkstyle/JaCoCo) ในหัวข้อ `สิ่งที่แก้`
   - เติมข้อความ prompt เต็มในส่วนหัวให้ตรงกับที่ข้อบกพร่องที่ 6 อ้าง `"Keep the Javadoc"` และอ้างถึง Javadoc 7 declarations ให้ตรงกับ README
   - ตรวจว่า `MovieCatalogTest` (11 ข้อ) มี unit test กรณีหนัง `rating == null` เพื่อกัน regression หรือยัง
5. **ปรับปรุงไฟล์ `.feature` และตาราง Story:**
   - เพิ่ม **happy path สำหรับการเรียงตามตัวอักษร (`alphabetically`)** ใน `movie_sort.feature` (หรือปรับให้ขอบเขตตรงกับ Story 2 `"Sort movies, newest first"`)
   - พิจารณาเพิ่ม boundary scenario รอบวันที่ `1 November 1968` ใน `movie_unrated.feature` (เช่น `1968-10-31` vs `1968-11-01`)
   - นำประโยค Story 4 จาก `movie_unrated.feature` มาปรับในตาราง Story ของ README ให้เป็นมุมมองผู้ใช้, เพิ่มเลขลำดับ `1–6` ให้ชัด (แก้ปัญหา `Medium` ซ้ำ 3 เรื่อง) และปรับรูปแบบวันที่ในตารางให้เป็นมาตรฐานเดียวกัน (`YYYY-MM-DD`)
6. **ข้อสังเกตเล็กน้อยด้านรูปแบบและการจัดกลุ่มงาน:**
   - PR `#1` แก้ถึง `16` ไฟล์ (`+410 -262`) เพราะรวม commit จัดรูปแบบ `google-java-format` (`1b04d13`) ไว้ด้วย แนะนำให้แยก PR ด้าน `style:` ออกจาก PR ฟังก์ชันในรอบถัดไป
   - คอมเมนต์ถามเรื่อง `.toList()` ใน PR `#1` ปักอยู่บนบรรทัด `@see #byRating(Rating)` แทนบรรทัด `.toList()` และมีคำพิมพ์ตก `"มีหน้า"` → `"มีหน้าที่"`
   - เว้นวรรคหลัง `:` ในบรรทัด `board ของทีม:https://...` ใน README
   - ภาพบอร์ด Jira ขั้นที่ 2 และ 6 ถูกตัดคอลัมน์บางส่วน รอบถัดไปแนะนำให้ซูมออกให้เห็นครบทั้ง 6 คอลัมน์และอัปเดตบอร์ดระหว่างทำงานจริง
   - ใน commit สัญญา `3fb0bd0` สามารถเพิ่ม trailer `AI-assisted: none` และ `Co-authored-by:` เพื่อให้ตรวจอัตโนมัติและเห็นเครดิตคู่ได้ง่ายขึ้น

---

การใช้ AI: ร่างและเรียบเรียงรีวิวนี้ด้วยความช่วยเหลือจาก Gemini โดยตรวจทานข้อมูลและข้อสรุปทั้งหมดโดย `Beamkungkub` และ `Patiphanraksadi`
