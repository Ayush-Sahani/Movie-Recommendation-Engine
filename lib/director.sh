#!/bin/bash

# Member 4: Director-based search.
# Arguments: director, dataset_path
recommend_by_director() {
    local director="$1"
    local dataset="$2"

    # Validate director input.
    if [[ -z "${director//[[:space:]]/}" ]]; then
        print_error "Director name cannot be empty."
        return 1
    fi

    # Check whether the dataset exists.
    check_dataset "$dataset" || return 1

    # Find movies matching the director name.
    local results
    results=$(awk -F',' -v target="$director" '
        BEGIN {
            target_lowercase = tolower(target)
        }
        NR > 1 {
            if (tolower($6) == target_lowercase) {
                print $0
            }
        }
    ' "$dataset") || {
        print_error "Failed to search the movie dataset."
        return 1
    }

    # Handle cases where no movies are found.
    if [[ -z "$results" ]]; then
        print_info "No movies found matching director: $director"
        return 0
    fi

    # Display matching movies with the CSV header.
    {
        head -n 1 "$dataset"
        printf "%s\n" "$results"
    } | column -t -s ','
}
