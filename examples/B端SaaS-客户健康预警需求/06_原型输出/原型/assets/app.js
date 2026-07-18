function toast(message) {
  var box = document.getElementById("toast");
  if (!box) return;
  box.textContent = message;
  box.hidden = false;
  window.clearTimeout(window.__toastTimer);
  window.__toastTimer = window.setTimeout(function () {
    box.hidden = true;
  }, 2600);
}

document.querySelectorAll("[data-toast]").forEach(function (button) {
  button.addEventListener("click", function () {
    toast(button.getAttribute("data-toast"));
  });
});

document.querySelectorAll("[data-open-modal]").forEach(function (button) {
  button.addEventListener("click", function () {
    var modal = document.getElementById(button.getAttribute("data-open-modal"));
    if (modal) modal.hidden = false;
  });
});

document.querySelectorAll("[data-close-modal]").forEach(function (button) {
  button.addEventListener("click", function () {
    var modal = button.closest(".modal");
    if (modal) modal.hidden = true;
  });
});

var applyFilter = document.getElementById("applyFilter");
if (applyFilter) {
  applyFilter.addEventListener("click", function () {
    var value = document.getElementById("riskFilter").value;
    var rows = Array.prototype.slice.call(document.querySelectorAll("#customerTable tbody tr"));
    var visible = 0;
    rows.forEach(function (row) {
      var show = value === "all" || row.getAttribute("data-risk") === value;
      if (value === "none") show = false;
      row.hidden = !show;
      if (show) visible += 1;
    });
    document.getElementById("emptyState").hidden = visible !== 0;
    toast("筛选已应用，当前显示 " + visible + " 个客户");
  });
}

var saveFollow = document.getElementById("saveFollow");
if (saveFollow) {
  saveFollow.addEventListener("click", function () {
    var rows = document.getElementById("followRows");
    var tr = document.createElement("tr");
    tr.innerHTML = "<td>2026-07-18</td><td>林可</td><td>" +
      document.getElementById("followAction").value +
      "</td><td>" + document.getElementById("nextStep").value + "</td>";
    rows.appendChild(tr);
    document.getElementById("followModal").hidden = true;
    toast("跟进记录已保存");
  });
}

var saveRules = document.getElementById("saveRules");
if (saveRules) {
  saveRules.addEventListener("click", function () {
    toast("规则已保存，将在下次健康分刷新时生效");
  });
}

