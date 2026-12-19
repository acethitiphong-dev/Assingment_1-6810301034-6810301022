Feature: Movies before 1968 have no rating
  As a concerned parent
  So that I am not misled by a movie that has no rating
  I want a movie released before 1 November 1968 to stay out of every rating filter

  Scenario: Happy path - an unrated old movie comes last when sorted newest first
    Given a movie "Men In Black" rated "PG-13" released in 1997 is in the catalog
    And a movie "Alien" rated "R" released in 1979 is in the catalog
    And a movie "Psycho" with no rating released in 1960 is in the catalog
    When I sort movies newest first
    Then I should see the titles "Men In Black, Alien, Psycho" in that order

  Scenario: Happy path - filtering by a rating does not show the unrated movie
    Given a movie "Men In Black" rated "PG-13" released in 1997 is in the catalog
    And a movie "Alien" rated "R" released in 1979 is in the catalog
    And a movie "Psycho" with no rating released in 1960 is in the catalog
    When I filter movies by rating "R"
    Then I should see "Alien"
    And I should not see "Psycho"

  Scenario: Sad path - the catalog holds only unrated old movies
    Given a movie "Psycho" with no rating released in 1960 is in the catalog
    When I filter movies by rating "PG-13"
    Then I should see no movies
