// scripts.js

// Basic client-side form validation for login and register
document.addEventListener("DOMContentLoaded", () => {
    const loginForm = document.querySelector("#loginForm");
    const registerForm = document.querySelector("#registerForm");

    if (loginForm) {
        loginForm.addEventListener("submit", function (e) {
            const email = this.email.value.trim();
            const password = this.password.value.trim();
            if (!email || !password) {
                alert("Please fill in both email and password.");
                e.preventDefault();
            }
        });
    }

    if (registerForm) {
        registerForm.addEventListener("submit", function (e) {
            const name = this.name.value.trim();
            const email = this.email.value.trim();
            const password = this.password.value.trim();
            if (!name || !email || !password) {
                alert("All fields are required.");
                e.preventDefault();
            }
        });
    }
});

// Handle quantity changes in cart (if used)
function updateQuantity(productId, action) {
    const qtyInput = document.getElementById(`qty-${productId}`);
    let currentQty = parseInt(qtyInput.value);
    if (action === "increase") {
        currentQty++;
    } else if (action === "decrease" && currentQty > 1) {
        currentQty--;
    }
    qtyInput.value = currentQty;

    // Optionally, you can submit the form or call an API to update the cart here
    // Example: document.getElementById(`cartForm-${productId}`).submit();
}

// Show image preview when uploading product image (admin)
function previewImage(event, previewId) {
    const reader = new FileReader();
    reader.onload = function () {
        const output = document.getElementById(previewId);
        output.src = reader.result;
    };
    reader.readAsDataURL(event.target.files[0]);
}
