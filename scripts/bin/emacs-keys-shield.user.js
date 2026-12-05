// ==UserScript==
// @name         Emacs keys shield
// @namespace    r4ppz
// @version      0.1.0
// @description  While an editable field is focused, hide Emacs-style key combos from page scripts so the native (GTK Emacs theme) editing command still runs.
// @match        *://*/*
// @run-at       document-start
// @grant        none
// ==/UserScript==

(() => {
  "use strict";

  // Keys to own while an editable element is focused. Edit freely.
  const CTRL = new Set(["a", "e", "b", "f", "n", "p", "d", "h", "k", "y", "w"]);
  const ALT = new Set(["b", "f", "d", "backspace"]);

  // Hostnames to skip entirely (e.g. editors that need their own keymap).
  const EXCLUDED_HOSTS = new Set(["docs.google.com"]);

  if (EXCLUDED_HOSTS.has(location.hostname)) return;

  const TEXT_INPUT_TYPES = new Set(["", "text", "search", "url", "email", "password", "tel", "number"]);

  function isEditable(el) {
    if (!el || el.nodeType !== 1) return false;
    if (el.isContentEditable || el.tagName === "TEXTAREA") return true;
    return el.tagName === "INPUT" && TEXT_INPUT_TYPES.has((el.type || "").toLowerCase());
  }

  function guard(e) {
    if (!e.isTrusted) return;
    // composedPath()[0] reaches into open shadow roots; fall back to target.
    const target = (e.composedPath && e.composedPath()[0]) || e.target;
    if (!isEditable(target)) return;

    const k = (e.key || "").toLowerCase();
    const ctrl = e.ctrlKey && !e.altKey && !e.metaKey && !e.shiftKey && CTRL.has(k);
    const alt = e.altKey && !e.ctrlKey && !e.metaKey && !e.shiftKey && ALT.has(k);

    // Deliberately NOT calling preventDefault(): the browser's default action
    // (the Emacs editing command) must still run. Only page listeners are cut off.
    if (ctrl || alt) e.stopImmediatePropagation();
  }

  for (const type of ["keydown", "keypress", "keyup"]) {
    window.addEventListener(type, guard, true);
  }
})();
