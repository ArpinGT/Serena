//js for nav menu
document.addEventListener("DOMContentLoaded", function () {
    const menuToggle = document.getElementById("menuToggle");
    const closeMenu = document.getElementById("closeMenu");
    const mainNav = document.getElementById("mainNav");
    const navOverlay = document.getElementById("navOverlay");

    function openMenu() {
        mainNav.classList.add("active");
        navOverlay.classList.add("active");
        document.body.style.overflow = "hidden";
    }

    function closeNav() {
        mainNav.classList.remove("active");
        navOverlay.classList.remove("active");
        document.body.style.overflow = "";
    }

    if (menuToggle) {
        menuToggle.addEventListener("click", openMenu);
    }

    if (closeMenu) {
        closeMenu.addEventListener("click", closeNav);
    }

    if (navOverlay) {
        navOverlay.addEventListener("click", closeNav);
    }

    // Close menu when clicking a nav link on mobile
    const navLinks = mainNav.querySelectorAll("a");
    navLinks.forEach(link => {
        link.addEventListener("click", function () {
            if (window.innerWidth <= 991) {
                closeNav();
            }
        });
    });

    // Optional: close menu on resize to desktop
    window.addEventListener("resize", function () {
        if (window.innerWidth > 991) {
            closeNav();
        }
    });
});
