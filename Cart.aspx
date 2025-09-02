<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Cart.aspx.cs" Inherits="Cart" %>


<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>StoreHub - Shopping Cart</title>
    <link href="https://fonts.googleapis.com/css2?family=Amazon+Ember:wght@400;700&display=swap" rel="stylesheet">
    <style>
         /* Color Palette & Font Variables */
:root {
    --amazon-blue: #131921;
    --amazon-light-blue: #232F3E;
    --amazon-orange: #FEBD69;
    --amazon-gold: #FF9900;
    --amazon-grey: #EAEDED;
    --text-color-dark: #111;
    --text-color-light: #565959;
    --white-color: #fff;
    --border-color: #D5D9D9;
}

/* Base Styles */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Amazon Ember', Roboto, Arial, sans-serif; /* Fallback fonts */
}

body {
    background-color: var(--amazon-grey);
    color: var(--text-color-dark);
    line-height: 1.6;
}

.container {
    max-width: 1500px;
    margin: 0 auto;
    padding: 20px;
}

a {
    text-decoration: none;
    color: var(--amazon-blue);
    transition: color 0.2s ease;
}

a:hover {
    text-decoration: underline;
}

ul {
    list-style: none;
}

button {
    cursor: pointer;
    border: none;
    background: transparent;
    padding: 0;
}
        /* Header - Top Navigation */
.top-nav {
    background-color: var(--amazon-blue);
    color: var(--white-color);
    display: flex;
    align-items: center;
    padding-left:15px;
    padding-top: 0;
    min-height: 60px;
    flex-wrap: wrap; /* Allows wrapping on smaller screens */
    gap: 50px;
    position: sticky;
    top: 0;
    overflow: hidden;
    z-index: 1000;
}

.nav-left, .nav-right {
    display: flex;
    align-items: center;
    gap: 15px;
}
.nav-left .logo img {
    hight: 100px; /* store hub logo height */
    width: 100px;
}

.location-picker {
    display: flex;
    flex-direction: column;
    font-size: 0.8rem;
    line-height: 1.2;
    cursor: pointer;
}

.location-picker span {
    font-size: 1rem;
}

.location-picker:hover {
    outline: 1px solid var(--white-color);
    border-radius: 2px;
}

.nav-search {
    flex-grow: 1;
    display: flex;
    max-width: 800px;
    margin: 0 10px;
    height: 40px;
    border-radius: 4px;
    overflow: hidden;
}

.nav-search input {
    flex-grow: 1;
    border: none;
    padding: 10px;
    font-size: 1rem;
    outline: none;
}

.nav-search button {
    background-color: white;
    padding: 0 15px;
    display: flex;
    align-items: center;
    justify-content: center;
}

.nav-search button img {
    height: 22px;
    width: 22px;
}

.nav-search button:hover {
    background-color: white;
}

.nav-item {
    display: flex;
    align-items: center;
    gap: 15px;
    cursor: pointer;
    font-size: 0.85rem;
    padding: 10px 2px; /* For hover effect outline */
    border: 1px solid transparent; /* For hover effect outline */
    border-radius: 2px;
}

.nav-item:hover {
    border-color: var(--white-color);
}

.nav-item img {
    height: 25px;
    width: 25px;
}

.nav-item.account span {
    white-space: nowrap; /* Prevent "Account & Lists" from wrapping */
}

.cart-icon {
    position: relative;
    font-weight: 700;
}

.cart-icon #cart-count {
    position: absolute;
    top: 5px;
    left: 20px;
    background-color: var(--amazon-orange);
    color: var(--text-color-dark);
    font-size: 0.75rem;
    font-weight: 700;
    border-radius: 50%;
    padding: 2px 6px;
    min-width: 20px;
    text-align: center;
}

.hamburger-menu {
    display: none; /* Hidden by default on desktop */
    flex-direction: column;
    gap: 4px;
    cursor: pointer;
    padding: 5px;
    border: 1px solid transparent;
    border-radius: 3px;
}

.hamburger-menu:hover {
    border-color: var(--white-color);
}

.hamburger-menu span {
    display: block;
    width: 25px;
    height: 3px;
    background-color: var(--white-color);
}


/* Sub Navigation */
.sub-nav {
    background-color: var(--amazon-light-blue);
    color: var(--white-color);
    padding: 8px 20px;
    position: sticky;
    top: 100px;
    overflow: hidden;
    z-index: 1000;
}

.sub-nav-links {
    display: flex;
    gap: 20px;
    flex-wrap: wrap; /* Allows wrapping */
}

.sub-nav-links li a {
    color: var(--white-color);
    font-size: 0.9rem;
    white-space: nowrap;
    padding: 10px 8px;
    border: 1px solid transparent;
    border-radius: 2px;
}

.sub-nav-links li a:hover {
    border-color: var(--white-color);
    text-decoration: none;
}
        /* ===== Cart Layout ===== */
        .cart-page-section {
            max-width: 1400px;
            margin: 20px auto;
            padding: 0 20px;
            display: flex;
            gap: 20px;
            align-items: flex-start;
        }
        /* ===== Left Side ===== */
        .cart-items-list {
            flex: 3;
            background-color: white;
            padding: 20px;
            border-radius: 4px;
            box-shadow: 0 1px 2px rgba(0,0,0,0.1);
        }
        .cart-items-list h2 {
            font-size: 22px;
            font-weight: 400;
            margin-bottom: 15px;
        }
        .cart-item {
            display: flex;
            align-items: flex-start;
            gap: 16px;
            padding: 15px 0;
            border-bottom: 1px solid #ddd;
        }
        .cart-item:last-child {
            border-bottom: none;
        }
        .cart-item img {
            width: 150px;
            height: 150px;
            object-fit: contain;
            border: 1px solid #ddd;
            background-color: #fff;
            padding: 6px;
        }
        /* ===== Item Details ===== */
        .item-details {
            flex: 1;
        }
        .item-title {
            font-size: 16px;
            font-weight: 500;
            color: #007185;
            margin-bottom: 6px;
            cursor: pointer;
        }
        .item-title:hover {
            text-decoration: underline;
        }
        .price {
            font-size: 18px;
            font-weight: bold;
            color: #B12704;
            margin-bottom: 8px;
        }
        .item-actions {
            font-size: 14px;
            margin-top: 6px;
        }
        .item-actions a {
            color: #007185;
            cursor: pointer;
            margin-right: 10px;
        }
        .item-actions a:hover {
            text-decoration: underline;
        }
        select.qty-select {
            padding: 4px;
            border: 1px solid #ccc;
            font-size: 14px;
        }
        /* ===== Right Side ===== */
        .cart-summary {
            flex: 1;
            background-color: white;
            padding: 20px;
            border-radius: 4px;
            box-shadow: 0 1px 2px rgba(0,0,0,0.1);
            position: sticky;
            top: 20px;
        }
        .cart-summary p {
            font-size: 18px;
            margin-bottom: 15px;
        }
        .payment-options {
            margin-bottom: 15px;
        }
        .payment-options h3 {
            font-size: 16px;
            margin-bottom: 10px;
        }
        .payment-options label {
            display: block;
            font-size: 14px;
            margin-bottom: 6px;
        }
        .proceed-to-checkout {
            display: block;
            background-color: #ffd814;
            color: #111;
            padding: 10px;
            text-align: center;
            text-decoration: none;
            border-radius: 8px;
            font-weight: bold;
            font-size: 16px;
        }
        .proceed-to-checkout:hover {
            background-color: #f7ca00;
        }
        /* ===== Empty Cart ===== */
        .empty-cart {
            font-size: 16px;
            padding: 40px 0;
            color: #555;
            text-align: center;
        }
        /* "All" Button */
    .menu-btn {
  background: none;
  color: white;
  border: 1px solid transparent;  /* invisible border to keep alignment */
  padding: 5px 10px;
  font-size: 15px;
  cursor: pointer;
}

.menu-btn:hover {
  border: 1px solid var(--white-color); /* show all four borders */
  text-decoration: none;                /* no underline */
  background: none;                     /* keep background same */
}


    /* Sidebar */
    .sidebar {
      position: fixed;
      top: 0;
      left: -300px; /* hidden initially */
      width: 300px;
      height: 100%;
      background-color: #fff;
      box-shadow: 2px 0 5px rgba(0,0,0,0.5);
      transition: 0.3s;
      overflow-y: auto;
      z-index: 1000;
    }

    .sidebar.active {
      left: 0; /* visible */
    }

    /* Sidebar Header */
    .sidebar-header {
      background-color: #232f3e;
      color: white;
      padding: 15px;
      font-size: 20px;
      display: flex;
      justify-content: space-between;
      align-items: center;
    }

    .close-btn {
      font-size: 28px;
      cursor: pointer;
    }

    /* Sidebar Menu */
    .sidebar ul {
      list-style: none;
      margin: 0;
      padding: 0;
      color: black;
    }

    .sidebar ul li {
      padding: 12px 20px;
      border-bottom: 1px solid #ddd;
      cursor: pointer;
    }

    .sidebar ul li:hover {
      background-color: #f2f2f2;
    }

	/* Footer */
footer {
      background-color: #172337;
      color: #fff;
      padding: 40px 60px;
    }

    .footer-container {
      display: grid;
      grid-template-columns: 1.5fr 1fr 1fr 1fr 2fr;
      gap: 30px;
    }

    .footer-col h4 {
      font-size: 14px;
      margin-bottom: 12px;
      color: #878787;
    }

    .footer-col a {
      display: block;
      font-size: 14px;
      color: #fff;
      text-decoration: none;
      margin-bottom: 8px;
      transition: 0.3s;
    }

    .footer-col a:hover {
      text-decoration: underline;
    }

    .footer-address {
      font-size: 14px;
      line-height: 20px;
    }

    .footer-address span {
      display: block;
      margin-top: 6px;
    }

    .social-icons {
      margin-top: 12px;
    }

    .social-icons a {
      margin-right: 12px;
      font-size: 20px;
      color: #fff;
      text-decoration: none;
    }

    .bottom-bar {
      border-top: 1px solid #3c4858;
      margin-top: 20px;
      padding-top: 20px;
      display: flex;
      justify-content: space-between;
      align-items: center;
      flex-wrap: wrap;
      font-size: 14px;
      color: #ccc;
    }

    .bottom-links {
      display: flex;
      gap: 25px;
      flex-wrap: wrap;
    }

    .bottom-links div {
      display: flex;
      align-items: center;
      gap: 6px;
      cursor: pointer;
    }

    .payment-icons img {
      height: 25px;
      margin-left: 6px;
    }

    @media(max-width: 992px) {
      .footer-container {
        grid-template-columns: 1fr 1fr;
      }
    }

    @media(max-width: 600px) {
      .footer-container {
        grid-template-columns: 1fr;
      }
      .bottom-bar {
        flex-direction: column;
        text-align: center;
        gap: 15px;

.sign-in{
    color: var(--white-color);
    font-weight: 700;
    font-size: 0.9rem;
}
        /* ===== Responsive ===== */
        @media (max-width: 900px) {
            .cart-page-section {
                flex-direction: column;
            }
            .cart-summary {
                position: static;
                width: 100%;
            }
        }
    </style>
</head>
<body>
    <header class="top-nav">
        <div class="nav-left">
            <a href="Home.aspx" class="logo"><img src="img/LOGO.png" alt="StoreHub Logo"></a>
            <div class="location-picker">
                <p>📌 Deliver to India</p>
            </div>
        </div>
        <div class="nav-search">
            <input type="text" id="search-input" placeholder="Search StoreHub.in">
            <button id="search-button"><img src="img/searchlogo.jpg-removebg-preview.png" alt="Search"></button>
        </div>
        <div class="nav-right">
            <div class="nav-item account">
                <a href="Default.aspx" class="sign-in" style="color:white">Create New Account & Sign in</a>
            </div>
            <div class="nav-item cart-icon">
                <img src="img/cartlogo.jpg" alt="Cart">
                <span id="cart-count">0</span>
                <span>Cart</span>
            </div>
        </div>
    </header>


    <nav class="sub-nav">
        <ul id="category-filter" class="sub-nav-links">
            
            <!-- "All" Button -->
  <button class="menu-btn" id="openMenu">☰ All</button>

  <!-- Sidebar -->
  <div class="sidebar" id="sidebar">
    <div class="sidebar-header">
      <span>Hello, Sign in</span>
      <span class="close-btn" id="closeMenu">&times;</span>
    </div>
                    <ul>
                      <li><strong>Trending</strong></li>
                      <li><a style="color:black" href="furniture.aspx">Bestsellers</a></li>
                      <li><a style="color:black" href="toys.aspx">New Releases</a></li>
                      <li><a style="color:black" href="gym.aspx">dumbbells and Treadmill</a></li>
                      <li><strong>Digital Content and Devices</strong></li>
                      <li><a style="color:black" href="homeandkitchen.aspx">Home & Kitchen</a></li>
                      <li><a style="color:black" href="beauty.aspx">Beauty Products</a></li> 
                      <li><a style="color:black" href="mobiles.aspx">Mobiles</a></li>
                      <li><a style="color:black" href="computer.aspx">Computer</a></li>
                      <li><a style="color:black" href="electronics.aspx">TV & Speaker</a></li>
                      <li><strong>Shop by Category</strong></li>
                      <li><a style="color:black" href="mens.aspx">Mens</a></li>
                      <li><a style="color:black" href="womens.aspx">Womens</a></li>
                    </ul>
                  </div>

  <script>
      const sidebar = document.getElementById("sidebar");
      const openMenu = document.getElementById("openMenu");
      const closeMenu = document.getElementById("closeMenu");

      openMenu.addEventListener("click", () => {
          sidebar.classList.add("active");
      });

      closeMenu.addEventListener("click", () => {
          sidebar.classList.remove("active");
      });

      // Close sidebar if clicked outside
      window.addEventListener("click", (e) => {
          if (e.target !== sidebar && e.target !== openMenu && !sidebar.contains(e.target)) {
          sidebar.classList.remove("active");
      }
      });
  </script>

            <li><a href="todaysdeals.aspx" data-category="all">Today's Deals</a></li>
            <li><a href="Electronics.aspx" data-category="electronics">Electronics</a></li>
            <li><a href="Fashion.aspx" data-category="fashion">Fashion</a></li>
            <li><a href="Homeandkitchen.aspx" data-category="home-kitchen">Home & Kitchen</a></li>
            <li><a href="Books.aspx" data-category="books">Books</a></li>
            <li><a href="mobiles.aspx" data-category="mobiles">Mobiles</a></li>
            <li><a href="computer.aspx" data-category="computer">Computer</a></li>
            <li><a href="Gym.aspx" data-category="gym">Gym</a></li>
            <li><a href="toys.aspx" data-category="toys">Toys</a></li>
            <li><a href="beauty.aspx" data-category="beauty">Beauty</a></li>
            <li><a href="mens.aspx" data-category="mens">Mens</a></li>
            <li><a href="womens.aspx" data-category="womens">Womens</a></li>
            <li><a href="kids.aspx" data-category="kids">Kids</a></li>
            <li><a href="furniture.aspx" data-category="furniture">Furniture</a></li>
            <li><a href="grocery.aspx" data-category="grocery">Grocery</a></li>
        </ul>
    </nav>
    <!-- Main Cart Layout -->
    <main class="cart-page-section">
        <!-- Left -->
        <div class="cart-items-list">
            <h2>Shopping Cart</h2>
            <div id="cart-items-list"></div>
        </div>
        <!-- Right -->
        <div class="cart-summary">
            <p>Subtotal (<span id="total-items">0</span> items): <span id="cart-total">₹0.00</span></p>
            <div class="payment-options">
                <h3>Select Payment Method</h3>
                <label><input type="radio" name="payment-method" value="card" checked> Credit/Debit Card</label>
                <label><input type="radio" name="payment-method" value="upi"> UPI</label>
                <label><input type="radio" name="payment-method" value="cod"> Cash on Delivery</label>
                <label><input type="radio" name="payment-method" value="netbanking"> Net Banking</label>
            </div>
            <a href="address.aspx" class="proceed-to-checkout">Proceed to Buy</a>
        </div>
    </main>

	<footer>
    <div class="footer-container">
      <!-- About -->
      <div class="footer-col">
        <h4>ABOUT</h4>
        <a href="#">Contact Us</a>
        <a href="#">About Us</a>
        <a href="#">Careers</a>
        <a href="#">Flipkart Stories</a>
        <a href="#">Press</a>
        <a href="#">Corporate Information</a>
      </div>

      <!-- Group Companies -->
      <div class="footer-col">
        <h4>GROUP COMPANIES</h4>
        <a href="#">Myntra</a>
        <a href="#">Cleartrip</a>
        <a href="#">Shopsy</a>
      </div>

      <!-- Help -->
      <div class="footer-col">
        <h4>HELP</h4>
        <a href="#">Payments</a>
        <a href="#">Shipping</a>
        <a href="#">Cancellation & Returns</a>
        <a href="#">FAQ</a>
      </div>

      <!-- Consumer Policy -->
      <div class="footer-col">
        <h4>CONSUMER POLICY</h4>
        <a href="#">Cancellation & Returns</a>
        <a href="#">Terms Of Use</a>
        <a href="#">Security</a>
        <a href="#">Privacy</a>
        <a href="#">Sitemap</a>
        <a href="#">Grievance Redressal</a>
        <a href="#">EPR Compliance</a>
      </div>

      <!-- Address & Social -->
      <div class="footer-col footer-address">
        <h4>Mail Us:</h4>
        StoreHub Private Limited,<br>
        Buildings Alyssa, Begonia & Clove Embassy Tech Village,<br>
        Outer Ring Road, Devarabeesanahalli Village,<br>
        Bengaluru, 560103,<br>
        Karnataka, India
        <br><br>
        <h4>Registered Office Address:</h4>
        StoreHub Internet Private Limited,<br>
        Buildings Alyssa, Begonia & Clove Embassy Tech Village,<br>
        Outer Ring Road, Devarabeesanahalli Village,<br>
        Bengaluru, 560103,<br>
        Karnataka, India<br>
        CIN : U51109KA2012PTC066107<br>
        Telephone: <span style="color:#00aaff;">044-45614700 / 044-67415800</span>

      </div>
    </div>

    <!-- Bottom Bar -->
    <div class="bottom-bar">
      <div class="bottom-links">
        <div>📦 Become a Seller</div>
        <div>⭐ Advertise</div>
        <div>🎁 Gift Cards</div>
        <div>❓ Help Center</div>
      </div>
      <div>© 2025 Arbaz Khan & Ashraf Khan</div>
      <div class="payment-icons">
        <img src="https://img.icons8.com/color/48/visa.png"/>
        <img src="https://img.icons8.com/color/48/mastercard.png"/>
        <img src="https://img.icons8.com/color/48/rupay.png"/>
        <img src="https://img.icons8.com/color/48/discover.png"/>
      </div>
    </div>
  </footer>	

    <!-- JS -->
    <script>
        function formatIndianCurrency(amount) {
            return `₹${amount.toFixed(2).replace(/\B(?=(\d{3})+(?!\d))/g, ',')}`;
        }
        let cart = JSON.parse(localStorage.getItem('amazonCloneCart')) || [];
        function renderCart() {
            const list = document.getElementById('cart-items-list');
            const totalSpan = document.getElementById('cart-total');
            const totalItemsSpan = document.getElementById('total-items');
            list.innerHTML = '';
            let total = 0, totalItems = 0;
            if (cart.length === 0) {
                list.innerHTML = '<div class="empty-cart">Your cart is empty.</div>';
            } else {
                cart.forEach(item => {
                    total += item.price * item.quantity;
                totalItems += item.quantity;
                const div = document.createElement('div');
                div.className = 'cart-item';
                div.innerHTML = `
                    <img src="${item.image}" alt="${item.name}">
                    <div class="item-details">
                        <div class="item-title">${item.name}</div>
                        <div class="price">${formatIndianCurrency(item.price * item.quantity)}</div>
                        <div>
                            <select class="qty-select" data-id="${item.id}">
                                ${[...Array(10)].map((_,i)=>`<option value="${i+1}" ${item.quantity===i+1?'selected':''}>Qty: ${i+1}</option>`).join('')}
                </select>
            </div>
            <div class="item-actions">
                <a class="delete-link" data-id="${item.id}">Delete</a>
            </div>
        </div>
                    `;
                list.appendChild(div);
            });
        }
        totalSpan.textContent = formatIndianCurrency(total);
        totalItemsSpan.textContent = totalItems;
        document.getElementById('cart-count').textContent = totalItems;
        list.querySelectorAll('.qty-select').forEach(sel => {
            sel.addEventListener('change', e => updateQuantity(parseInt(e.target.dataset.id), parseInt(e.target.value)));
        });
        list.querySelectorAll('.delete-link').forEach(link => {
            link.addEventListener('click', e => removeFromCart(parseInt(e.target.dataset.id)));
        });
        }
        function updateQuantity(productId, qty) {
            const item = cart.find(i => i.id === productId);
            if (item) {
                item.quantity = qty;
                saveCart();
                renderCart();
            }
        }
        function removeFromCart(productId) {
            cart = cart.filter(i => i.id !== productId);
            saveCart();
            renderCart();
        }
        function saveCart() {
            localStorage.setItem('amazonCloneCart', JSON.stringify(cart));
        }
        document.addEventListener('DOMContentLoaded', renderCart);
    </script>
</body>
</html>