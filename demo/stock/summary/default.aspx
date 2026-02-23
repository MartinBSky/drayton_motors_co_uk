<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>



<form id="form1" runat="server"></form>

<script>

async function fetchAndEditRepeaterJson(file, responseDataType = "list") {
  // For use with repeater items producing json.
  // These need to be parsed and edited before being used as json.
  // Not needed for details pages as these can be sent without any wrapping html.
  const req = await fetch(file);
  const data = await req.text();
  // Traverse the DOM to find the repeater text content
  // (contains the json to be edited slightly)
  const parser = new DOMParser();
  const doc = parser.parseFromString(data, "text/html");
  const repeaterContent = [...doc.querySelectorAll(`[bsk-data-response="${responseDataType}"]`)]
  // Remove trailing comma from last item in list, and wrap in array brackets
  // const editedList = `[${repeaterContent.replace(/},.*$/, "}")}]`;
  // const json = JSON.parse(editedList);

  let returnData;
  if (responseDataType === "list") {
    returnData = repeaterContent.map(el => JSON.parse(el.textContent.trim()))
  } else if (responseDataType === "details") {
    returnData = JSON.parse(repeaterContent[0].textContent.trim())
  }
  return returnData;
}

async function main() {
// example usage
// const url = `/find-us-json?no_head=true&COGDealerID=8719`
const url = `/api/stock/summary/?no_head=true`
const x = await fetchAndEditRepeaterJson(url, "details");
console.log( x )
}


main()


</script>
