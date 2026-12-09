"use strict";

const progressPanel = document.querySelector(".progress-panel");
const status = document.querySelector("#status");
const progress = document.querySelector("#progress");
const checkboxes = Array.from(document.querySelectorAll("[data-done]"));
const french = document.documentElement.lang === "fr";
const storageKey = "publisher-invoice-lab-v1";

let completed = new Set();
try {
  const stored = JSON.parse(localStorage.getItem(storageKey));
  if (Array.isArray(stored)) completed = new Set(stored);
} catch {
  // Keep the checklist available for this session when storage is unavailable.
}

function updateProgress() {
  const count = checkboxes.filter(checkbox => checkbox.checked).length;
  status.textContent = french
    ? count + (count > 1 ? " étapes terminées sur " : " étape terminée sur ") + checkboxes.length
    : count + " of " + checkboxes.length + " steps complete";
  progress.value = count;
}

for (const checkbox of checkboxes) {
  checkbox.checked = completed.has(checkbox.dataset.done);
  checkbox.closest("label").hidden = false;
  checkbox.addEventListener("change", () => {
    if (checkbox.checked) completed.add(checkbox.dataset.done);
    else completed.delete(checkbox.dataset.done);
    try {
      localStorage.setItem(storageKey, JSON.stringify([...completed]));
    } catch {
      // Progress still updates if local storage is disabled.
    }
    updateProgress();
  });
}

progress.max = checkboxes.length;
progressPanel.hidden = false;
updateProgress();

