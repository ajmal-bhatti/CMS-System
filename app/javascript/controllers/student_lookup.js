document.addEventListener("DOMContentLoaded", function () {
  const regInput = document.getElementById("registration_number");
  const firstName = document.getElementById("first_name");
  const lastName = document.getElementById("last_name");
  const address = document.getElementById("address");
  const regError = document.getElementById("reg_error");
  const submitBtn = document.getElementById("submit_fee");

  // Prevent Enter from submitting the form in registration field
  regInput.addEventListener("keypress", function (e) {
    if (e.key === "Enter") {
      e.preventDefault();
      fetchStudent();
    }
  });

  function fetchStudent() {
    fetch(`/student_infos/find?registration_no=${regInput.value}`)
      .then(response => response.json())
      .then(data => {
        if (data && data.first_name) {
          firstName.value = data.first_name;
          lastName.value = data.last_name;
          address.value = data.address;
          regError.style.display = "none";
          submitBtn.disabled = false;
        } else {
          firstName.value = "";
          lastName.value = "";
          address.value = "";
          regError.style.display = "block";
          submitBtn.disabled = true;
        }
      })
      .catch(() => {
        regError.style.display = "block";
        submitBtn.disabled = true;
      });
  }
});
