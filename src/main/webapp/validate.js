document.getElementById("regForm").addEventListener("submit", function (e) {
    const email = document.getElementById("email").value.trim();
    const phone = document.getElementById("phone").value.trim();
    const dobVal = document.getElementById("dob").value;
    const pct = parseFloat(document.getElementById("prevPercentage").value);

    const emailRegex = /^[\w.+-]+@[\w-]+\.[\w.]+$/;
    if (!emailRegex.test(email)) {
        alert("Please enter a valid email address.");
        e.preventDefault();
        return;
    }

    if (!/^\d{10}$/.test(phone)) {
        alert("Please enter a valid 10-digit phone number.");
        e.preventDefault();
        return;
    }

    if (!dobVal) {
        alert("Please select your date of birth.");
        e.preventDefault();
        return;
    }

    const dob = new Date(dobVal);
    const today = new Date();
    let age = today.getFullYear() - dob.getFullYear();
    const monthDiff = today.getMonth() - dob.getMonth();
    if (monthDiff < 0 || (monthDiff === 0 && today.getDate() < dob.getDate())) {
        age--;
    }

    if (age < 17) {
        alert("Applicant must be at least 17 years old.");
        e.preventDefault();
        return;
    }

    if (isNaN(pct) || pct < 45 || pct > 100) {
        alert("Qualifying percentage must be between 45 and 100.");
        e.preventDefault();
    }
});
