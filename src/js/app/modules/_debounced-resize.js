// Define a function to create and dispatch a debounced resize event
window.setupDebouncedResizeEvent = function (timeoutLength = 100) {
  let timeoutFunc;

  // Create a custom event with the name 'debouncedResize'
  const debouncedResizeEvent = new Event("resized");

  // Listen to the window's 'resize' event
  window.addEventListener("resize", () => {
    // Clear any previously set timeouts to ensure debouncing
    clearTimeout(timeoutFunc);

    // Set a new timeout to dispatch the custom event
    timeoutFunc = setTimeout(() => {
      window.dispatchEvent(debouncedResizeEvent);
    }, timeoutLength);
  });
};

// Call this function once to set up the debounced event
window.setupDebouncedResizeEvent();
