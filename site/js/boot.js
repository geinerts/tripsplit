// Runs in <head>, before the first paint. It sets the class that story.js would set
// later, so the CSS draws the page in the story layout from the start instead of
// switching to it once the deferred scripts have run (see story.css). The checks are
// the ones story.js makes.
(function () {
  'use strict';

  var root = document.documentElement;
  if (!('IntersectionObserver' in window) || !window.matchMedia) return;
  if (!window.matchMedia('(min-height: 560px)').matches) return;
  root.classList.add('story-on');

  // If story.js never sets the story up (it failed to load, or stopped on an error),
  // the page goes back to its plain layout.
  window.addEventListener('load', function () {
    if (!document.querySelector('.story--ready')) root.classList.remove('story-on');
  });
})();
