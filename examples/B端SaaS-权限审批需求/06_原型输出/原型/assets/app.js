const toastRegion = document.querySelector(".toast-region");

function showToast(message, type = "success") {
  if (!toastRegion) return;
  const toast = document.createElement("div");
  toast.className = `toast ${type}`;
  toast.textContent = message;
  toastRegion.appendChild(toast);
  window.setTimeout(() => toast.remove(), 3200);
}

function currentPage() {
  return document.body.dataset.page;
}

function initRequestPage() {
  const form = document.querySelector("#requestForm");
  const failButton = document.querySelector("[data-demo-fail]");
  if (!form) return;

  form.addEventListener("submit", (event) => {
    event.preventDefault();
    const data = new FormData(form);
    const permission = data.get("permission");
    const duration = data.get("duration");
    const reason = String(data.get("reason") || "").trim();

    if (["report", "contract", "budget"].includes(permission) && reason.length < 20) {
      showToast("高敏权限申请理由不少于 20 字。", "error");
      return;
    }

    if (["report", "contract", "budget"].includes(permission) && duration === "permanent") {
      showToast("高敏权限不能选择长期有效。", "error");
      return;
    }

    const id = `REQ-${new Date().getFullYear()}0718-${Math.floor(Math.random() * 900 + 100)}`;
    showToast(`申请已提交，编号 ${id}，已进入审批队列。`);
  });

  failButton?.addEventListener("click", () => {
    showToast("提交失败：当前权限已有进行中的申请。", "error");
  });
}

const approvals = [
  {
    id: "REQ-20260718-024",
    applicant: "林若安",
    permission: "报表导出",
    resource: "华东区 Q3 增长复盘报表",
    risk: "高",
    status: "待审批",
    createdAt: "2026-07-18 09:12"
  },
  {
    id: "REQ-20260718-019",
    applicant: "周予",
    permission: "合同台账",
    resource: "华南区续约合同",
    risk: "高",
    status: "二级审批中",
    createdAt: "2026-07-18 08:44"
  },
  {
    id: "REQ-20260717-088",
    applicant: "陈汀",
    permission: "预算看板",
    resource: "市场部 Q4 预算",
    risk: "中",
    status: "授权异常",
    createdAt: "2026-07-17 17:30"
  },
  {
    id: "REQ-20260717-052",
    applicant: "沈砚",
    permission: "项目空间管理员",
    resource: "北辰项目空间",
    risk: "中",
    status: "已完成",
    createdAt: "2026-07-17 14:05"
  }
];

function statusClass(status) {
  if (status === "授权异常") return "status-error";
  if (status === "已完成") return "status-done";
  return "status-pending";
}

function initApprovalListPage() {
  const tbody = document.querySelector("#approvalRows");
  const empty = document.querySelector("#emptyState");
  const count = document.querySelector("#resultCount");
  const status = document.querySelector("#statusFilter");
  const permission = document.querySelector("#permissionFilter");
  const risk = document.querySelector("#riskFilter");
  const keyword = document.querySelector("#keywordFilter");
  const clear = document.querySelector("#clearFilters");
  const emptyClear = document.querySelector("#emptyClear");
  if (!tbody) return;

  function render() {
    const q = String(keyword.value || "").trim().toLowerCase();
    const rows = approvals.filter((item) => {
      const matchesStatus = status.value === "all" || item.status === status.value;
      const matchesPermission = permission.value === "all" || item.permission === permission.value;
      const matchesRisk = risk.value === "all" || item.risk === risk.value;
      const haystack = `${item.id} ${item.applicant} ${item.resource}`.toLowerCase();
      return matchesStatus && matchesPermission && matchesRisk && haystack.includes(q);
    });

    tbody.innerHTML = rows.map((item) => `
      <tr>
        <td>${item.id}</td>
        <td>${item.applicant}</td>
        <td>${item.permission}</td>
        <td>${item.resource}</td>
        <td><span class="badge ${item.risk === "高" ? "warn" : "info"}">${item.risk}</span></td>
        <td><span class="status-pill ${statusClass(item.status)}">${item.status}</span></td>
        <td>${item.createdAt}</td>
        <td><a class="ghost-btn" href="approval-detail.html">查看</a></td>
      </tr>
    `).join("");

    count.textContent = `${rows.length} 条`;
    empty.classList.toggle("hidden", rows.length > 0);
  }

  function resetFilters() {
    status.value = "all";
    permission.value = "all";
    risk.value = "all";
    keyword.value = "";
    render();
    showToast("筛选条件已清空。");
  }

  [status, permission, risk, keyword].forEach((node) => {
    node.addEventListener("input", render);
  });
  clear.addEventListener("click", resetFilters);
  emptyClear.addEventListener("click", resetFilters);
  render();
}

function initApprovalDetailPage() {
  const modal = document.querySelector("#decisionModal");
  const modalTitle = document.querySelector("#modalTitle");
  const decisionForm = document.querySelector("#decisionForm");
  const decisionNote = document.querySelector("#decisionNote");
  const detailStatus = document.querySelector("#detailStatus");
  const timeline = document.querySelector("#timeline");
  const retry = document.querySelector("#retryGrant");
  let decisionType = "approve";

  document.querySelectorAll("[data-open-modal]").forEach((button) => {
    button.addEventListener("click", () => {
      decisionType = button.dataset.openModal;
      modalTitle.textContent = decisionType === "approve" ? "通过审批" : "拒绝审批";
      decisionNote.value = "";
      modal.showModal();
    });
  });

  decisionForm?.addEventListener("submit", (event) => {
    event.preventDefault();
    const note = decisionNote.value.trim();
    if (!note) {
      showToast("请填写处理意见。", "error");
      return;
    }

    const passed = decisionType === "approve";
    detailStatus.textContent = passed ? "二级审批中" : "已拒绝";
    detailStatus.className = `status-pill ${passed ? "status-pending" : "status-error"}`;
    timeline.insertAdjacentHTML("beforeend", `
      <li><strong>${passed ? "一级审批通过" : "审批拒绝"}</strong><span>张遥，刚刚</span><p>${note}</p></li>
    `);
    modal.close();
    showToast(passed ? "审批已通过，进入二级审批。" : "审批已拒绝，申请人将收到结果。", passed ? "success" : "error");
  });

  retry?.addEventListener("click", () => {
    detailStatus.textContent = "已完成";
    detailStatus.className = "status-pill status-done";
    timeline.insertAdjacentHTML("beforeend", `
      <li><strong>授权重试成功</strong><span>系统，刚刚</span><p>权限已同步到报表服务，有效期 30 天。</p></li>
    `);
    showToast("授权重试成功，权限已生效。");
  });
}

function initRuleConfigPage() {
  const form = document.querySelector("#ruleForm");
  const mode = document.querySelector("#ruleMode");
  const addRule = document.querySelector("#addRule");
  const conflict = document.querySelector("#loadConflict");
  const disable = document.querySelector("#disableRule");
  const existing = new Set(["报表导出", "合同台账", "项目空间管理员"]);
  if (!form) return;

  addRule?.addEventListener("click", () => {
    form.reset();
    form.elements.enabled.checked = true;
    mode.textContent = "新增";
    showToast("已切换到新增规则。");
  });

  conflict?.addEventListener("click", () => {
    form.elements.permissionType.value = "报表导出";
    form.elements.approver.value = "财务负责人 张遥";
    mode.textContent = "冲突示例";
    showToast("已载入冲突示例，保存会触发校验失败。", "error");
  });

  disable?.addEventListener("click", () => {
    form.elements.enabled.checked = false;
    showToast("当前规则已标记为停用，保存后生效。");
  });

  document.querySelectorAll(".rule-card").forEach((card) => {
    card.addEventListener("click", () => {
      form.elements.permissionType.value = card.dataset.rule;
      form.elements.approver.value = card.querySelector("span").textContent.split("/")[1].trim();
      mode.textContent = "编辑";
      showToast(`已载入 ${card.dataset.rule} 规则。`);
    });
  });

  form.addEventListener("submit", (event) => {
    event.preventDefault();
    const data = new FormData(form);
    const permission = data.get("permissionType");
    const approver = String(data.get("approver") || "").trim();
    const enabled = data.get("enabled") === "on";
    const editing = mode.textContent === "编辑";

    if (!permission || !approver) {
      showToast("权限类型和一级审批人必填。", "error");
      return;
    }

    if (enabled && existing.has(permission) && !editing) {
      showToast(`保存失败：${permission} 已存在启用规则。`, "error");
      return;
    }

    existing.add(permission);
    mode.textContent = "编辑";
    showToast("规则保存成功。");
  });
}

const page = currentPage();
if (page === "request") initRequestPage();
if (page === "approval-list") initApprovalListPage();
if (page === "approval-detail") initApprovalDetailPage();
if (page === "rule-config") initRuleConfigPage();
