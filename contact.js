// The e-mail address never appears as plain text in the HTML.
// It is stored as reversed base64 and only decoded on click (or before printing).
// To change it:  printf %s 'new@address.com' | base64 | rev
(function () {
  const ENCODED = "t92YuwWah12ZAlnZmVmck5WZuQHbvNne";
  const decode = () => atob(ENCODED.split("").reverse().join(""));

  function reveal(slot) {
    const addr = decode();
    const a = document.createElement("a");
    a.href = "mailto:" + addr;
    a.textContent = addr;
    slot.replaceChildren(a);
  }

  const slots = document.querySelectorAll(".js-email");
  slots.forEach((slot) => {
    const btn = document.createElement("button");
    btn.type = "button";
    btn.className = "reveal-btn";
    btn.textContent = "Show e-mail";
    btn.addEventListener("click", () => reveal(slot), { once: true });
    slot.replaceChildren(btn);
  });

  // Printed CV must always contain the address.
  window.addEventListener("beforeprint", () => slots.forEach(reveal));
})();
