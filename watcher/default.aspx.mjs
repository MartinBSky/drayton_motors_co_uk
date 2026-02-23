/* Config Object : START */
const config = {
  franchise: 'ford',
  dealerships: [123, 456, 789],
  dealershipsToExclude: [123, 456, 789],
  title: 'Tes Homepage'
}
/* Config Object : END */
const template = config => /*html*/`




<h1>${config.title}</h1>
<h2>Test last</h2>
<div>The dealers to include are : ${config.dealerships}</div>
<ul>
  <li>${config.dealerships.join(',')}</li>
</ul>




`
/* Exports : START */
export { config, template }
/* Exports : END */