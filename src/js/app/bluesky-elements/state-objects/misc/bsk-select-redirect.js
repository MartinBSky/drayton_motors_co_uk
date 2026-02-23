export const bskSelectRedirect = {
  title: null,
  subtitle: null,
  redirectTo(e) {
    const selectedValue = e.target.value;
    if (selectedValue !== "") {
      window.location.href = selectedValue;
    }
  },
};
