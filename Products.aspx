<%@ Page Title="" Language="C#" MasterPageFile="~/Master/Site.Master" AutoEventWireup="true" CodeBehind="Products.aspx.cs" Inherits="Serena.Products" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <!-- ========== BREADCRUMB SECTION WITH TITLE ========== -->
    <div class="breadcrumb-section">
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="#">Home</a></li>
                    <li class="breadcrumb-item active" aria-current="page">Shop</li>
                </ol>
            </nav>
            <h1>Shop Our Collection</h1>
    </div>

    <!-- ========== MAIN SHOP CONTENT ========== -->
    <div class="mb-5">
        <div class="row">
            <!-- Filter Sidebar -->
            <div class="col-lg-3">
                <div class="filter-sidebar">
                    <h5><i class="fas fa-filter me-2"></i>Filters</h5>

                    <!-- Search Filter -->
                    <div class="filter-group">
                        <label class="fw-bold mb-2">Search Products</label>
                        <input type="text" id="searchInput" class="form-control" placeholder="Search by name...">
                    </div>

                    <!-- Category Filter -->
                    <div class="filter-group">
                        <label class="fw-bold mb-2">Category</label>
                        <div class="form-check">
                            <input class="form-check-input category-filter" type="checkbox" value="all" id="catAll" checked>
                            <label class="form-check-label" for="catAll">All Products</label>
                        </div>
                        <div class="form-check">
                            <input class="form-check-input category-filter" type="checkbox" value="Serena Souvenir" id="catSerena">
                            <label class="form-check-label" for="catSerena">Serena Souvenir</label>
                        </div>
                        <div class="form-check">
                            <input class="form-check-input category-filter" type="checkbox" value="Pandora San Merkum" id="catPandora">
                            <label class="form-check-label" for="catPandora">Pandora San Merkum</label>
                        </div>
                        <div class="form-check">
                            <input class="form-check-input category-filter" type="checkbox" value="Lustr Glossist" id="catLustr">
                            <label class="form-check-label" for="catLustr">Lustr Glossist</label>
                        </div>
                    </div>

                    <!-- Price Range Filter -->
                    <div class="filter-group">
                        <label class="fw-bold mb-2">Price Range</label>
                        <input type="range" class="form-range" id="priceRange" min="0" max="50" step="1" value="50">
                        <div class="d-flex justify-content-between mt-2">
                            <span>$0</span>
                            <span class="price-value">Max: $<span id="priceValue">50</span></span>
                        </div>
                    </div>

                    <button id="resetFilters" class="btn btn-outline-secondary w-100 mt-3">
                        <i class="fas fa-undo-alt me-2"></i>Reset Filters
                    </button>
                </div>
            </div>

            <!-- Product Grid -->
            <div class="col-lg-9">
                <!-- Results Count -->
                <div class="d-flex justify-content-between align-items-center mb-3">
                    <p class="text-muted mb-0" id="resultsCount">Showing X products</p>
                </div>

                <div class="row g-4" id="productGrid">
                    <!-- Products will be dynamically inserted here -->
                </div>

                <!-- Pagination -->
                <div id="paginationContainer" class="mt-4"></div>
            </div>
        </div>
    </div>


</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="ScriptContent" runat="server">
    <script>
        // Product Data (based on image description)
        const allProducts = [
            { id: 1, name: "Serena Souvenir", description: "Souvenir Decorative Box", price: 19.00, currency: "$", image: "https://placehold.co/400x300/e9ecef/6c757d?text=Souvenir+Box", category: "Serena Souvenir" },
            { id: 2, name: "Serena Souvenir", description: "Souvenir Decorative Mini", price: 15.00, currency: "$", image: "https://placehold.co/400x300/e9ecef/6c757d?text=Wooden+Keepsake", category: "Serena Souvenir" },
            { id: 3, name: "Serena Souvenir", description: "Souvenir Decorative", price: 15.00, currency: "€", image: "https://placehold.co/400x300/e9ecef/6c757d?text=European+Style", category: "Serena Souvenir" },
            { id: 4, name: "Serena Souvenir", description: "1/2\" Wooden Box with Lid", price: 15.00, currency: "$", image: "https://placehold.co/400x300/e9ecef/6c757d?text=Wooden+Box", category: "Serena Souvenir" },
            { id: 5, name: "Serena Souvenir", description: "Souvenir Decorative Figurine", price: 15.00, currency: "$", image: "https://placehold.co/400x300/e9ecef/6c757d?text=Carved+Artifact", category: "Serena Souvenir" },
            { id: 6, name: "Serena Souvenir", description: "Souvenir Décoration Fleur", price: 15.00, currency: "$", image: "https://placehold.co/400x300/e9ecef/6c757d?text=French+Inspired", category: "Serena Souvenir" },
            { id: 7, name: "Serena Souvenir", description: "Souvenir Décoratif", price: 15.00, currency: "$", image: "https://placehold.co/400x300/e9ecef/6c757d?text=Artisan+Design", category: "Serena Souvenir" },
            { id: 8, name: "Pandora San Merkum", description: "Decorative necklace set in silver", price: 19.00, currency: "$", image: "https://placehold.co/400x300/e9ecef/6c757d?text=Necklace+Set", category: "Pandora San Merkum" },
            { id: 9, name: "Lustr Glossist", description: "Decorative pendant with chain", price: 15.00, currency: "$", image: "https://placehold.co/400x300/e9ecef/6c757d?text=Pendant+Charm", category: "Lustr Glossist" },
            { id: 10, name: "Serena Souvenir", description: "Handcrafted Ceramic Mug", price: 22.00, currency: "$", image: "https://placehold.co/400x300/e9ecef/6c757d?text=Ceramic+Mug", category: "Serena Souvenir" },
            { id: 11, name: "Serena Souvenir", description: "Embroidered Tote Bag", price: 18.00, currency: "$", image: "https://placehold.co/400x300/e9ecef/6c757d?text=Tote+Bag", category: "Serena Souvenir" },
            { id: 12, name: "Pandora San Merkum", description: "Silver Earring Set", price: 25.00, currency: "$", image: "https://placehold.co/400x300/e9ecef/6c757d?text=Earring+Set", category: "Pandora San Merkum" },
            { id: 13, name: "Lustr Glossist", description: "Crystal Keychain", price: 12.00, currency: "$", image: "https://placehold.co/400x300/e9ecef/6c757d?text=Keychain", category: "Lustr Glossist" },
            { id: 14, name: "Serena Souvenir", description: "Miniature Snow Globe", price: 28.00, currency: "$", image: "https://placehold.co/400x300/e9ecef/6c757d?text=Snow+Globe", category: "Serena Souvenir" },
            { id: 15, name: "Serena Souvenir", description: "Hand-painted Postcards Set", price: 9.00, currency: "$", image: "https://placehold.co/400x300/e9ecef/6c757d?text=Postcards", category: "Serena Souvenir" }
        ];

        let currentPage = 1;
        const productsPerPage = 9;
        let filteredProducts = [...allProducts];

        // DOM Elements
        const productGrid = document.getElementById('productGrid');
        const paginationContainer = document.getElementById('paginationContainer');
        const searchInput = document.getElementById('searchInput');
        const priceRange = document.getElementById('priceRange');
        const priceValue = document.getElementById('priceValue');
        const resetBtn = document.getElementById('resetFilters');
        const resultsCount = document.getElementById('resultsCount');
        const categoryCheckboxes = document.querySelectorAll('.category-filter');

        // Filter Functions
        function filterProducts() {
            const searchTerm = searchInput.value.toLowerCase();
            const maxPrice = parseFloat(priceRange.value);

            // Get selected categories
            const selectedCategories = [];
            categoryCheckboxes.forEach(checkbox => {
                if (checkbox.checked && checkbox.value !== 'all') {
                    selectedCategories.push(checkbox.value);
                }
            });

            // Check if "All" is checked or no specific category selected
            const allChecked = document.getElementById('catAll').checked;
            const useAllCategories = allChecked || selectedCategories.length === 0;

            filteredProducts = allProducts.filter(product => {
                // Search filter
                const matchesSearch = product.name.toLowerCase().includes(searchTerm) ||
                    product.description.toLowerCase().includes(searchTerm);

                // Price filter
                const matchesPrice = product.price <= maxPrice;

                // Category filter
                let matchesCategory = true;
                if (!useAllCategories) {
                    matchesCategory = selectedCategories.includes(product.category);
                }

                return matchesSearch && matchesPrice && matchesCategory;
            });

            // Reset to page 1 when filters change
            currentPage = 1;
            renderProducts();
            renderPagination();
        }

        // Render Products for Current Page
        function renderProducts() {
            const startIndex = (currentPage - 1) * productsPerPage;
            const endIndex = startIndex + productsPerPage;
            const productsToShow = filteredProducts.slice(startIndex, endIndex);

            // Update results count
            resultsCount.textContent = `Showing ${productsToShow.length} of ${filteredProducts.length} products`;

            if (productsToShow.length === 0) {
                productGrid.innerHTML = `
        <div class="col-12">
          <div class="no-results">
            <i class="fas fa-search"></i>
            <h5>No products found</h5>
            <p class="text-muted">Try adjusting your filters or search term</p>
          </div>
        </div>
      `;
                return;
            }

            productGrid.innerHTML = productsToShow.map(product => `
      <div class="col-md-6 col-lg-4">
        <div class="product-card">
          <img src="${product.image}" alt="${product.name}" class="product-img">
          <div class="card-body">
            <h5 class="product-title">${product.name}</h5>
            <p class="product-desc">${product.description}</p>
            <div class="product-price">${product.currency}${product.price.toFixed(2)}</div>
            <button class="btn-add-cart" onclick="addToCart(${product.id})">
              <i class="fas fa-shopping-cart me-2"></i>Add to Cart
            </button>
          </div>
        </div>
      </div>
    `).join('');
        }

        // Render Pagination
        function renderPagination() {
            const totalPages = Math.ceil(filteredProducts.length / productsPerPage);

            if (totalPages <= 1) {
                paginationContainer.innerHTML = '';
                return;
            }

            let paginationHTML = '<nav><ul class="pagination">';

            // Previous button
            paginationHTML += `
      <li class="page-item ${currentPage === 1 ? 'disabled' : ''}">
        <a class="page-link" href="#" data-page="${currentPage - 1}">&laquo;</a>
      </li>
    `;

            // Page numbers
            for (let i = 1; i <= totalPages; i++) {
                if (i === 1 || i === totalPages || (i >= currentPage - 1 && i <= currentPage + 1)) {
                    paginationHTML += `
          <li class="page-item ${currentPage === i ? 'active' : ''}">
            <a class="page-link" href="#" data-page="${i}">${i}</a>
          </li>
        `;
                } else if (i === currentPage - 2 || i === currentPage + 2) {
                    paginationHTML += `<li class="page-item disabled"><span class="page-link">...</span></li>`;
                }
            }

            // Next button
            paginationHTML += `
      <li class="page-item ${currentPage === totalPages ? 'disabled' : ''}">
        <a class="page-link" href="#" data-page="${currentPage + 1}">&raquo;</a>
      </li>
    `;

            paginationHTML += '</ul></nav>';
            paginationContainer.innerHTML = paginationHTML;

            // Add event listeners to pagination links
            document.querySelectorAll('.page-link[data-page]').forEach(link => {
                link.addEventListener('click', (e) => {
                    e.preventDefault();
                    const page = parseInt(link.dataset.page);
                    if (!isNaN(page) && page >= 1 && page <= totalPages) {
                        currentPage = page;
                        renderProducts();
                        renderPagination();
                        // Scroll to top of product grid
                        productGrid.scrollIntoView({ behavior: 'smooth', block: 'start' });
                    }
                });
            });
        }

        // Add to Cart Function
        window.addToCart = function (productId) {
            const product = allProducts.find(p => p.id === productId);
            if (product) {
                alert(`Added "${product.name}" to cart!\nPrice: ${product.currency}${product.price.toFixed(2)}`);
                // You can implement actual cart functionality here
            }
        };

        // Reset Filters
        function resetFilters() {
            searchInput.value = '';
            priceRange.value = '50';
            priceValue.textContent = '50';
            document.getElementById('catAll').checked = true;
            document.getElementById('catSerena').checked = false;
            document.getElementById('catPandora').checked = false;
            document.getElementById('catLustr').checked = false;
            filterProducts();
        }

        // Event Listeners
        searchInput.addEventListener('input', filterProducts);
        priceRange.addEventListener('input', (e) => {
            priceValue.textContent = e.target.value;
            filterProducts();
        });
        resetBtn.addEventListener('click', resetFilters);

        // Category filter listeners
        categoryCheckboxes.forEach(checkbox => {
            checkbox.addEventListener('change', (e) => {
                if (e.target.value === 'all') {
                    if (e.target.checked) {
                        // Uncheck all other categories
                        document.getElementById('catSerena').checked = false;
                        document.getElementById('catPandora').checked = false;
                        document.getElementById('catLustr').checked = false;
                    }
                } else {
                    // If any specific category is checked, uncheck "All"
                    if (e.target.checked) {
                        document.getElementById('catAll').checked = false;
                    }
                    // If all specific categories are unchecked, check "All"
                    const anyChecked = document.getElementById('catSerena').checked ||
                        document.getElementById('catPandora').checked ||
                        document.getElementById('catLustr').checked;
                    if (!anyChecked) {
                        document.getElementById('catAll').checked = true;
                    }
                }
                filterProducts();
            });
        });

        // Initial render
        filterProducts();
    </script>
</asp:Content>
