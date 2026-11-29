// Shared quick split page: keep the chosen person visible in the switcher.
(function () {
  var on = document.querySelector('.segment.on');
  var track = on && on.parentElement;
  if (!track || track.scrollWidth <= track.clientWidth) return;
  track.scrollLeft = on.offsetLeft - (track.clientWidth - on.offsetWidth) / 2;
})();
