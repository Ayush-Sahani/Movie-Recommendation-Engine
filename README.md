# Movie Recommendation Engine

A command-line Movie Recommendation Engine built using **Bash scripting** as part of the Scripting Workshop course project.

The application uses a cleaned IMDb Top 1000 movie dataset and provides movie discovery through metadata-based searches. It also supports recording personal movie ratings, saving user preferences, and navigating features through an interactive terminal menu.

## 1. Features

| Feature | Description | Status |
|---|---|---|
| Genre-based search | Find movies belonging to a specified genre | Implemented |
| Year-based search | Find movies within an inclusive release-year range | Implemented |
| Personal movie ratings | Record or update a user's rating for a movie | Implemented |
| User preferences | Save or update preferred genres and minimum ratings | Implemented |
| Interactive menu | Access application functionality through a terminal menu | Implemented |
| Minimum IMDb rating search | Find movies above a specified IMDb rating | Pending |
| Director-based search | Find movies by director | Pending PR #6 |

## 2. Dataset

The project uses a third-party copy of the **IMDb Top 1000 Movies Dataset**.

The dataset contains movie information such as titles, genres, IMDb ratings, release years, and directors.

### Dataset source

- Dataset: IMDb Top 1000 Movies
- Source repository: [Top 1000 IMDb Rated Movies Analysis](https://github.com/Elliott-dev/Top-1000-IMDB-Rated-Movies-Analysis)
- Raw filename: `imdb_top_1000.csv`

### Data preprocessing

The project includes a preprocessing script that:

1. Downloads the raw IMDb dataset.
2. Validates the required CSV columns.
3. Removes records with invalid or missing required values.
4. Normalizes genre values using `|` as a separator.
5. Generates sequential movie IDs.
6. Extracts the relevant movie information.
7. Produces a cleaned CSV file for the application.

The cleaned dataset is stored at:

`data/movies_clean.csv`

### Cleaned dataset schema

The application uses the following six-column CSV format:

| Column | Description |
|---|---|
| `ID` | Unique sequential movie identifier |
| `Title` | Movie title |
| `Genre` | Movie genres separated by `|` |
| `Rating` | IMDb rating |
| `Year` | Movie release year |
| `Director` | Movie director |

Example:

```csv
ID,Title,Genre,Rating,Year,Director
1,The Shawshank Redemption,Drama,9.3,1994,Frank Darabont
2,The Godfather,Crime|Drama,9.2,1972,Francis Ford Coppola
3,The Dark Knight,Action|Crime|Drama,9.0,2008,Christopher Nolan
```

All recommendation modules use this shared dataset and its six-column schema.

## 3. Project Structure

```text
Movie-Recommendation-Engine/
│
├── movies.sh
├── README.md
├── .gitignore
│
├── data/
│   ├── raw/
│   │   └── imdb_top_1000.csv
│   ├── movies_clean.csv
│   ├── user_ratings.csv
│   └── user_preferences.csv
│
├── scripts/
│   └── download_dataset.sh
│
├── lib/
│   ├── common.sh
│   ├── genre.sh
│   ├── rating.sh
│   ├── year.sh
│   ├── director.sh
│   ├── feedback.sh
│   └── menu.sh
│
└── tests/
    └── test_movies.sh
```

### Directory description

- `movies.sh`: Main application entry point and command-line dispatcher.
- `data/`: Contains the cleaned movie dataset and user-related CSV files.
- `data/raw/`: Stores the downloaded raw dataset locally.
- `scripts/`: Contains dataset downloading and preprocessing scripts.
- `lib/`: Contains individual feature modules and shared utility functions.
- `tests/`: Contains project validation scripts.

## 4. Requirements

The project requires:

- Bash
- Python 3
- `curl`
- `awk`
- `sed`
- `grep`
- `head`
- `tail`
- `column`

A Unix-like environment such as macOS or Linux is recommended.

Python is used by the dataset downloading and preprocessing script. No third-party Python packages are required.

## 5. Setup and Installation

### Step 1: Clone the repository

```bash
git clone https://github.com/Tek-Night/Movie-Recommendation-Engine.git
cd Movie-Recommendation-Engine
```

### Step 2: Set executable permissions

```bash
chmod +x movies.sh
chmod +x scripts/download_dataset.sh
chmod +x tests/test_movies.sh
```

### Step 3: Set up the dataset

The cleaned dataset is included in the repository, so the application can be used immediately after cloning.

To regenerate the cleaned dataset:

```bash
./scripts/download_dataset.sh
```

To force a fresh download of the raw dataset:

```bash
./scripts/download_dataset.sh --force
```

The script downloads the raw CSV into `data/raw/`, validates it, and regenerates `data/movies_clean.csv`.

The raw dataset is not committed to the repository. The cleaned dataset is committed so all team members can work with the same data.

## 6. Usage

The application can be used through command-line arguments or its interactive terminal menu.

### Display help

```bash
./movies.sh --help
```

### Genre-based search

```bash
./movies.sh --genre Drama
```

Finds movies belonging to the specified genre.

Genre matching is case-insensitive and checks individual genres in the pipe-separated genre column.

### Year-based search

```bash
./movies.sh --year 2000-2010
```

Finds movies released between 2000 and 2010, including both boundary years.

The expected format is:

```text
START_YEAR-END_YEAR
```

For example:

```bash
./movies.sh --year 1990-1999
```

### Record a personal movie rating

```bash
./movies.sh --rate 1 9.5
```

Records a personal rating of `9.5` for the movie with ID `1`.

Ratings must be numeric values between `0` and `10`. If a rating already exists for that movie ID, it is updated instead of creating another entry.

### Interactive menu

```bash
./movies.sh
```

Running the application without arguments opens the interactive terminal menu.

The menu provides options to:

1. Find movies by genre.
2. Find movies by minimum IMDb rating.
3. Find movies by year range.
4. Find movies by director.
5. Rate a movie.
6. Save preferences.
7. Exit.

Features that are still pending implementation will not work until their respective modules are completed.

## 7. User Data Management

The application stores user-specific information separately from the main movie dataset.

### `data/user_ratings.csv`

Stores personal ratings submitted by the user.

Format:

```csv
MovieID,UserRating
1,9.5
2,8.5
```

Each movie ID has one stored rating. Submitting another rating for the same movie updates the existing entry.

### `data/user_preferences.csv`

Stores user preferences.

Format:

```csv
Preference,Value
genre,Sci-Fi
min_rating,8.5
```

The current preference functionality supports saving and updating preference values such as a preferred genre and minimum rating.

These preferences are stored locally. They are not currently applied automatically to generate personalized recommendations.

## 8. Testing

The project includes a basic test script:

```bash
./tests/test_movies.sh
```

The setup tests validate:

- Required project files exist.
- The cleaned dataset has the expected CSV header.
- The dataset contains movie records.
- Shell scripts pass Bash syntax validation.
- The main application responds to the help command.

Individual feature modules should also be tested with valid inputs, invalid inputs, and cases where no matching movies exist.

For example:

```bash
bash -n movies.sh lib/*.sh
./movies.sh --genre Drama
./movies.sh --year 2000-2010
./movies.sh --rate 1 9.5
```

## 9. Team Development

The project is divided into separate modules so that each team member can implement and maintain a specific part of the application.

| Module | Responsibility |
|---|---|
| Genre | Genre-based movie search |
| Rating | Minimum IMDb rating search |
| Year | Release-year and year-range search |
| Director | Director-based movie search |
| Feedback | Recording personal movie ratings and preferences |
| Menu | Interactive terminal interface |
| Common | Shared utility functions and error handling |
| Main | Application entry point and command dispatching |

Each feature is maintained in its own shell script under `lib/`.

### Development guidelines

1. All modules must use the shared cleaned dataset.
2. The six-column CSV schema must remain consistent.
3. Feature logic should be implemented in separate reusable functions.
4. Shared functions from `lib/common.sh` should be used wherever appropriate.
5. Changes should be tested before integration.
6. Team members should coordinate before modifying another member's module.

## 10. Limitations

- The dataset contains a selected collection of movies rather than an exhaustive movie catalogue.
- Search results depend on the metadata available in the dataset.
- User ratings and preferences are stored locally in CSV files.
- Saved preferences are not yet used to automatically generate personalized recommendations.
- The application does not currently implement machine learning, collaborative filtering, or content-based recommendation algorithms.
- Some planned search features are still pending implementation.

## 11. License and Attribution

This project uses a third-party copy of IMDb Top 1000 movie data for educational purposes.

The dataset's redistribution and usage conditions should be checked against its original source before redistributing the raw data.

The application code and dataset should be treated as separate materials with their respective licensing terms.

---

**Project:** Movie Recommendation Engine  
**Course:** Scripting Workshop  
**Implementation:** Bash Shell Scripting  
**Repository:** [Tek-Night/Movie-Recommendation-Engine](https://github.com/Tek-Night/Movie-Recommendation-Engine)
