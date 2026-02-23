import fetch from "node-fetch";

export async function getDesignTokensData(useLegacyDataSource) {
  const urlPath = useLegacyDataSource ? "/" : "/dev/";
  const formDataUrl = `https://bsk-design-tokens.alexrafteremail.workers.dev${urlPath}`
  const response = await fetch(formDataUrl);
  const dataFromUrl = await response.json();
  return dataFromUrl;
}
