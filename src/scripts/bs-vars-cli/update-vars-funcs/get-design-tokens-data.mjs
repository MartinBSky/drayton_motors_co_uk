export async function getDesignTokensData() {
  const formDataUrl = "https://bsk-design-tokens.alexrafteremail.workers.dev/";
  const response = await fetch(formDataUrl);
  const dataFromUrl = await response.json();
  return dataFromUrl;
}
