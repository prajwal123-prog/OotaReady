
document.addEventListener("DOMContentLoaded", function () {

    const searchInput = document.getElementById("customerSearch");
    const customerRows = document.querySelectorAll(".customer-row");
    const emptyMessage = document.getElementById("customerSearchEmpty");

    if (!searchInput || !emptyMessage || customerRows.length === 0) {
        return;
    }

    searchInput.addEventListener("input", function () {

        const searchValue = searchInput.value.trim().toLowerCase();

        let visibleCount = 0;

        customerRows.forEach(function (row) {

            const name = row.querySelector(".customer-name")?.textContent.toLowerCase() || "";
            const email = row.querySelector(".customer-email")?.textContent.toLowerCase() || "";
            const phone = row.querySelector(".customer-phone")?.textContent.toLowerCase() || "";

            const matches =
                name.includes(searchValue) ||
                email.includes(searchValue) ||
                phone.includes(searchValue);

            row.hidden = !matches;

            if (matches) {
                visibleCount++;
            }
        });

        // Display a message when no customers match
        emptyMessage.hidden = visibleCount !== 0;

    });

});
