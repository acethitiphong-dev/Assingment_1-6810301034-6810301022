Tool: Claude (Sonnet 5.5), unedited draft
Date: 2026-12-14
Prompt: docs/ai/backlog-prompt.txt
Input: docs/intent/movie-filter.md and the release rules in ReleasePolicy.java and Movie.java

# Backlog draft: 4 more stories for Rotten Potatoes

Points and priority are the assistant's guesses. The team estimates them again.

## Story 3: Show all movies

Asked by the intent: yes ("In the full list the newest movies come first"; the Lo-Fi of card 1 has a "Show all" link).
  
``` 
As a moviegoer
So that I can see the full movie list after filtering by rating
I want to clear the rating filter and see every movie, newest first

## Happy path
- When I filter by "PG-13" I see only "Men In Black". When I click "Show all" I see "Men In Black" (1997) before "Alien" (1979).

## Sad paths
- When the catalogue has no movies, I see no movies.

Drafted by: assistant (Claude), edited by ParisonBoomkein
Confirmed by: acethitiphong-dev, 2026-12-19
```

Points: 1. Priority: Medium.

## Story 4: Movies before 1 November 1968 have no rating

Asked by the intent: no. It comes from the release rule in ReleasePolicy (a rating is required from 1 November 1968; older movies may have none).

```
Title: Movies before 1968 have no rating

As a concerned parent
So that I am not misled by a movie that has no rating
I want a movie released before 1 November 1968 to be shown as "Not rated" and never to appear when I filter by a rating

## Happy path
- The catalogue has "Men In Black" (PG-13, 1997), "Alien" (R, 1979) and "Psycho" (no rating, 1960). With no filter I see them in this order: "Men In Black", "Alien", "Psycho", and "Psycho" is shown as "Not rated". When I filter by "R" I see only "Alien" and I do not see "Psycho".

## Sad paths
- When the catalogue holds only movies released before 1 November 1968 without a rating and I filter by any rating, I see no movies.

Not asked by the intent: comes from the release rule in ReleasePolicy.
Drafted by: assistant (Claude), edited by ParisonBoomkein
Confirmed by: acethitiphong-dev, 2026-12-19
```

Points: 2. Priority: Medium.

## Story 5: Choose several ratings at once

Asked by the intent: no. The intent only asks the open question "Should several ratings be selectable at once?". The customer has not decided.

```
Title: Choose several ratings at once

As a concerned parent with children of different ages
So that I can see the movies that suit all my children in one list
I want to pick more than one rating and see the movies that match any of the ratings I picked

## Happy path
- The catalogue has "Men In Black" (PG-13, 1997), "Aladdin" (G, 1992) and "Alien" (R, 1979). When I pick "G" and "R" I see "Aladdin" before "Alien" and I do not see "Men In Black".

## Sad paths
- When no movie matches the ratings I picked, I see no movies.

Open question of the intent: the customer has not decided whether several ratings can be picked.
Drafted by: assistant (Claude), edited by ParisonBoomkein
Confirmed by: acethitiphong-dev, 2026-12-19
```

Points: 3. Priority: Low (Backlog; confirmed by the customer proxy 2026-12-19).

## Story 6: Search movies by title

Added later in the same chat on 2026-12-15, at B's request. Asked by the intent: no.

```
As a moviegoer
So that I can find the movie I want without scrolling through the whole list
I want to type part of a movie title and see only the movies whose title contains it, newest first

## Happy path
- When I type "men" (upper or lower case) I see only "Men In Black" and I do not see "Alien".

## Sad paths
- When no movie title contains what I typed, for example "xyz", I see no movies and the message "No movies found".

Drafted by: assistant (Claude), edited by ParisonBoomkein
Confirmed by: acethitiphong-dev, 2026-12-19
```

Points: 2. Priority: Medium.

## Assumptions not in the intent

- Story 3 uses the role "moviegoer", the same role as the Sort card.
- The label "Not rated" in story 4 is invented; the customer has not named it.
- The sad path of story 4 follows the rule in Movie.java that rejects a movie with no rating on or after 1 November 1968.
- The points above.

## Areas of concern

- Suitability is not the same as rating. A parent may still not want a PG-13 movie for a young child.
- Stories 4 and 5 are not asked by the intent. Do not move them into the Backlog before the customer proxy confirms them.
