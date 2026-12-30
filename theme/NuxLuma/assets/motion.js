/* Native, progressive enhancement for an already-selected tab. No interception of links or forms. */
(() => {
  'use strict';
  const content = document.querySelector('[data-nux-motion-content]');
  if (!content || typeof Element.prototype.animate !== 'function') return;
  const reduced = window.matchMedia('(prefers-reduced-motion: reduce)');
  const last = new WeakMap();
  const activeAnimations = new Set();
  let nativeTransition = false;
  window.addEventListener('pagereveal', event => {
    nativeTransition = !!event.viewTransition;
  }, {once:true});
  function track(animation) {
    activeAnimations.add(animation);
    animation.finished.then(() => activeAnimations.delete(animation), () => activeAnimations.delete(animation));
  }
  // Not every navigation participates in a view transition (reload, older browser,
  // slow navigation, or browser policy). Use a short, non-blocking entrance instead.
  requestAnimationFrame(() => requestAnimationFrame(() => {
    if (reduced.matches || nativeTransition) return;
    try { if (document.documentElement.matches(':active-view-transition')) return; } catch (_) {}
    const animation = content.animate(
      [{opacity:.85,transform:'translateY(2px)'},{opacity:1,transform:'none'}],
      {duration:165,easing:'cubic-bezier(.2,.75,.3,1)'});
    track(animation);
  }));
  function panelFor(tab) {
    if (!(tab instanceof Element) || !content.contains(tab)) return null;
    const controls = tab.getAttribute('aria-controls');
    const target = controls ? '#' + controls : (
      tab.getAttribute('data-bs-target') || tab.getAttribute('data-coreui-target') ||
      tab.getAttribute('data-target') || tab.getAttribute('href') || '');
    // Only actual document-fragment IDs, not URLs or arbitrary selectors.
    if (!target.startsWith('#') || target.length < 2) return null;
    const panel = document.getElementById(target.slice(1));
    return panel && content.contains(panel) ? panel : null;
  }
  function animatePanel(tab) {
    if (reduced.matches) return;
    const panel = panelFor(tab);
    if (!panel) return;
    requestAnimationFrame(() => {
      if (reduced.matches || !panel.isConnected || panel.hidden ||
          panel.getAttribute('aria-hidden') === 'true' || panel.getClientRects().length === 0 ||
          getComputedStyle(panel).visibility === 'hidden') return;
      const now = performance.now();
      if (now - (last.get(panel) ?? -Infinity) < 250) return;
      last.set(panel, now);
      const animation = panel.animate(
        [{opacity: .82, transform: 'translateY(2px)'}, {opacity: 1, transform: 'translateY(0)'}],
        {duration: 150, easing: 'cubic-bezier(.2,.75,.3,1)'});
      track(animation);
    });
  }
  // Native Bootstrap, Tabler and CoreUI tabs.
  for (const name of ['shown.bs.tab', 'shown.coreui.tab']) {
    content.addEventListener(name, event => animatePanel(event.target));
  }
  // Plugin tabs commonly implement WAI-ARIA directly; observe selections, not clicks.
  // This also handles arrow-key navigation without touching event handlers.
  const observer = new MutationObserver(records => {
    for (const item of records) {
      const tab = item.target;
      if (item.oldValue !== 'true' && tab.getAttribute('role') === 'tab' &&
          tab.getAttribute('aria-selected') === 'true') animatePanel(tab);
    }
  });
  observer.observe(content, {subtree:true, attributes:true, attributeOldValue:true, attributeFilter:['aria-selected']});
  const cancelMotion = () => {
    if (reduced.matches) for (const animation of activeAnimations) animation.cancel();
  };
  if (typeof reduced.addEventListener === 'function') reduced.addEventListener('change', cancelMotion);
  else if (typeof reduced.addListener === 'function') reduced.addListener(cancelMotion);
  // A restored page must not remain in the middle of an animation.
  window.addEventListener('pagehide', () => {
    for (const animation of activeAnimations) animation.cancel();
  });
})();
