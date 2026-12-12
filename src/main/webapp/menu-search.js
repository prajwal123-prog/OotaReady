
document.addEventListener("DOMContentLoaded", function () {

    const searchInput = document.getElementById("menuSearchInput");
    const searchButton = document.getElementById("menuSearchButton");
    const menuGrid = document.getElementById("menuGrid");
    const noResults = document.getElementById("menuNoResults");

    // Get all menu cards
    const menuCards = menuGrid
        ? menuGrid.querySelectorAll(".food-card")
        : [];

    // Check whether required elements exist
    if (!searchInput || !searchButton || !menuGrid || !noResults) {
        return;
    }


    // Search menu items
    function searchMenu(scrollToResults) {

        const searchValue = searchInput.value.trim().toLowerCase();

        let matchingItems = 0;

        menuCards.forEach(function (card) {

            const itemName =
                card.querySelector("h3")?.textContent.toLowerCase() || "";

            const category =
                card.querySelector(".food-category")?.textContent.toLowerCase() || "";

            const description =
                card.querySelector(".food-details p")?.textContent.toLowerCase() || "";

            // Check whether the search matches
            const matches =
                itemName.includes(searchValue) ||
                category.includes(searchValue) ||
                description.includes(searchValue);

            // Show or hide the menu card
            card.style.display = matches ? "" : "none";

            if (matches) {
                matchingItems++;
            }

        });


        // Display message when no items match
        noResults.hidden =
            searchValue === "" || matchingItems > 0;


        // Scroll only when Search button or Enter is used
        // Do not scroll while typing or deleting text
        if (scrollToResults && searchValue !== "") {

            menuGrid.scrollIntoView({
                behavior: "smooth",
                block: "start"
            });

        }

    }


    // Search while typing
    searchInput.addEventListener("input", function () {

        searchMenu(false);

    });


    // Search button click
    searchButton.addEventListener("click", function () {

        searchMenu(true);

    });


    // Search when Enter is pressed
    searchInput.addEventListener("keydown", function (event) {

        if (event.key === "Enter") {

            event.preventDefault();

            searchMenu(true);

        }

    });

});
