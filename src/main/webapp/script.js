
document.addEventListener("DOMContentLoaded", function () {

    // =====================================
    // GET PAGE ELEMENTS
    // =====================================

    const searchForm = document.getElementById("searchForm");
    const searchInput = document.getElementById("searchInput");

    const restaurantGrid = document.querySelector(".restaurant-grid");
    const foodGrid = document.getElementById("foodGrid");

    const restaurantSection = document.getElementById("restaurants");
    const foodSection = document.getElementById("popular");

    const noResults = document.getElementById("noResults");

    if (!searchForm || !searchInput) {
        return;
    }

    // Get restaurant cards
    const restaurantCards = restaurantGrid
        ? Array.from(restaurantGrid.querySelectorAll(":scope > a"))
        : [];

    // Get food cards
    const foodCards = foodGrid
        ? Array.from(foodGrid.querySelectorAll(".food-card"))
        : [];

    const allCards = restaurantCards.concat(foodCards);


    // =====================================
    // SAVE ORIGINAL CARD STYLING
    // =====================================

    const originalDisplays = new WeakMap();

    allCards.forEach(function (card) {

        originalDisplays.set(card, {
            display: card.style.getPropertyValue("display"),
            priority: card.style.getPropertyPriority("display")
        });

    });


    // =====================================
    // PREVENT BROWSER SCROLL ANCHORING
    // =====================================

    document.documentElement.style.overflowAnchor = "none";

    document.body.style.overflowAnchor = "none";


    // Store original page height during searching
    let searchActive = false;
    let originalBodyHeight = "";
    let originalDocumentHeight = 0;

    // Prevent older scroll restorations from overriding newer ones
    let scrollUpdateId = 0;


    // =====================================
    // CANCEL ONGOING SMOOTH SCROLL
    // =====================================

    function cancelScrolling() {

        const currentX = window.scrollX;
        const currentY = window.scrollY;

        window.scrollTo({
            left: currentX,
            top: currentY,
            behavior: "instant"
        });

    }


    // =====================================
    // RESTORE PREVIOUS SCROLL POSITION
    // =====================================

    function preserveScrollPosition() {

        const currentX = window.scrollX;
        const currentY = window.scrollY;

        const updateId = ++scrollUpdateId;

        requestAnimationFrame(function () {

            requestAnimationFrame(function () {

                if (updateId !== scrollUpdateId) {
                    return;
                }

                window.scrollTo({
                    left: currentX,
                    top: currentY,
                    behavior: "instant"
                });

            });

        });

    }


    // =====================================
    // SHOW OR HIDE CARDS
    // =====================================

    function showCard(card) {

        const original = originalDisplays.get(card);

        card.hidden = false;

        if (original && original.display) {

            card.style.setProperty(
                "display",
                original.display,
                original.priority
            );

        } else {

            card.style.removeProperty("display");

        }

    }


    function hideCard(card) {

        card.hidden = true;

        // Important: restaurant links have inline display:block
        card.style.setProperty(
            "display",
            "none",
            "important"
        );

    }


    // =====================================
    // DISPLAY NO RESULTS MESSAGE
    // =====================================

    function showNoResults(show) {

        if (!noResults) {
            return;
        }

        noResults.textContent =
            "No matching restaurants or dishes found. Try another search.";

        noResults.hidden = !show;

        if (show) {

            noResults.style.setProperty(
                "display",
                "block",
                "important"
            );

        } else {

            noResults.style.setProperty(
                "display",
                "none",
                "important"
            );

        }

    }


    // =====================================
    // FILTER RESTAURANTS AND FOOD
    // =====================================

    function filterResults() {

        const keyword =
            searchInput.value.trim().toLowerCase();

        let restaurantMatches = 0;
        let foodMatches = 0;


        // Save original page height before filtering
        if (keyword !== "" && !searchActive) {

            originalBodyHeight = document.body.style.minHeight;

            originalDocumentHeight = Math.max(
                document.documentElement.scrollHeight,
                document.body.scrollHeight
            );

            document.body.style.minHeight =
                originalDocumentHeight + "px";

            searchActive = true;

        }


        // ---------------------------------
        // SEARCH RESTAURANTS
        // ---------------------------------

        restaurantCards.forEach(function (card) {

            const restaurantText =
                card.textContent.toLowerCase();

            const matches =
                keyword === "" || restaurantText.includes(keyword);

            if (matches) {

                showCard(card);
                restaurantMatches++;

            } else {

                hideCard(card);

            }

        });


        // ---------------------------------
        // SEARCH FOOD ITEMS
        // ---------------------------------

        foodCards.forEach(function (card) {

            const foodText =
                card.textContent.toLowerCase();

            const matches =
                keyword === "" || foodText.includes(keyword);

            if (matches) {

                showCard(card);
                foodMatches++;

            } else {

                hideCard(card);

            }

        });


        // ---------------------------------
        // CLEAR SEARCH
        // ---------------------------------

        if (keyword === "") {

            showNoResults(false);

            // Restore the original page height after
            // all restaurant and food cards are restored.
            if (searchActive) {

                const updateId = ++scrollUpdateId;

                requestAnimationFrame(function () {

                    requestAnimationFrame(function () {

                        if (updateId !== scrollUpdateId) {
                            return;
                        }

                        document.body.style.minHeight =
                            originalBodyHeight;

                        searchActive = false;
                        originalDocumentHeight = 0;

                    });

                });

            }

            return {
                restaurantMatches: restaurantMatches,
                foodMatches: foodMatches
            };

        }


        // ---------------------------------
        // NO RESULTS MESSAGE
        // ---------------------------------

        const totalMatches =
            restaurantMatches + foodMatches;

        showNoResults(totalMatches === 0);


        return {
            restaurantMatches: restaurantMatches,
            foodMatches: foodMatches
        };

    }


    // =====================================
    // SCROLL TO FIRST MATCHING RESULT
    // =====================================

    function scrollToResults(results) {

        let target = null;


        // Restaurant search results
        if (results.restaurantMatches > 0) {

            target = restaurantCards.find(function (card) {

                return !card.hidden;

            });

        }

        // Food search results
        else if (results.foodMatches > 0) {

            target = foodCards.find(function (card) {

                return !card.hidden;

            });

        }

        // No matching results
        else if (noResults) {

            target = noResults;

        }


        if (!target) {
            return;
        }


        // Get navbar height
        const navbar = document.querySelector(".navbar");

        const navbarHeight = navbar
            ? navbar.getBoundingClientRect().height
            : 0;


        // Scroll to the actual matching card
        requestAnimationFrame(function () {

            const targetPosition =
                target.getBoundingClientRect().top +
                window.scrollY -
                navbarHeight -
                20;

            window.scrollTo({

                top: Math.max(0, targetPosition),

                behavior: "smooth"

            });

        });

    }


    // =====================================
    // LIVE SEARCH WHILE TYPING
    // =====================================

    searchInput.addEventListener("input", function () {

        // Stop any previous automatic scrolling
        cancelScrolling();

        // Filter without moving the page
        filterResults();

        // Keep the same page position
        preserveScrollPosition();

    });


    // =====================================
    // SEARCH BUTTON AND ENTER KEY
    // =====================================

    searchForm.addEventListener("submit", function (event) {

        event.preventDefault();

        const keyword = searchInput.value.trim();

        const results = filterResults();


        // Keep the cursor in the search field
        searchInput.focus({
            preventScroll: true
        });


        // Scroll only when a search is submitted
        if (keyword !== "") {

            scrollToResults(results);

        }

    });


    // =====================================
    // CLEAR SEARCH
    // =====================================

    // Do not install a global Backspace handler.
    // Normal Backspace behaviour inside the search
    // input is sufficient and avoids browser shortcuts.

});
