export async function getDesignTokensData() {
  const formDataUrl = "https://api.val.town/v1/run/rafter.testFormData";
  const response = await fetch(formDataUrl);
  const dataFromUrl = await response.json();
  return dataFromUrl;
}
