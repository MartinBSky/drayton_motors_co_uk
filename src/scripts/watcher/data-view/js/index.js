

window.addEventListener('DOMContentLoaded', (event) => {

    (async () => {

            // const data = JSON.parse(document.getElementById('data').textContent);
            const data = await fetchData()

            async function fetchData() {
                const response = await fetch('/config');
                const data = await response.json();
                return data;
            }


    const main = document.getElementById('main');
    const firstFranchise = Object.keys(data)[0];
    const pathsWithConfigData = Object.keys(data[firstFranchise]).filter(p => p !== 'global').map(p => p.split('watcher/').pop());
    pathsWithConfigData.forEach(path => console.log(path));
    populateTableHead(data)

    pathsWithConfigData.sort();


    // Create an instance of VanillaTree
    const tree = new VanillaTree(main);

    // Add each path to the tree
    pathsWithConfigData.forEach(path => {
    if (document.querySelector(`[data-vtree-id="${path}"]`)) return
    const leafLabel = (path !== 'default.aspx') ? path.replace('default.aspx', '') : path;
    const leafId = `watcher/${path}`

    // Add the new leaf or branch
    tree.add({
    label: leafLabel,
    id: leafId,
    // parent: parentId
    });

    });

    main.addEventListener('vtree-select', (e) => {
    const matchingData = data[firstFranchise][e.detail.id]
    // populateTableHead();
    populateTableKeys(matchingData);
    populateFranchiseCols(data, matchingData.path)
    // populateTableRow(matchingData);
    });

    })();


    });

    function populateFranchiseCols(data, path) {
        console.log('populateFranchiseCols', path);
        // console.log('populateFranchiseCols', data);


        const table = document.getElementById('table');
        const tHead = table.querySelector('thead');
        Object.entries(data).forEach(insertCellData)
        // insertCellData(Object.entries(data)[0])

        function insertCellData(franchise) {
            const index = getCellIndex(franchise);
            const dataToInject = franchise[1][path]
            const tBody = table.querySelector('tbody');
            const rows = Array.from(tBody.querySelectorAll('tr'));
            Object.entries(dataToInject).forEach(([key, value], index) => {
                // console.log('key', key, index);
                // console.log(rows[index])
                const cell = document.createElement('td');
                cell.setAttribute('contenteditable', 'true')
                cell.textContent = value;
                rows[index].appendChild(cell);
            })

        }

        function getCellIndex(franchise) {
            const matchingCol = tHead.querySelector(`[data-franchise="${franchise[0]}"]`);
            return matchingCol.cellIndex;
        }

        // const parsedData = JSON.parse(document.getElementById('data').textContent);
    }


    function populateTableKeys(matchingData) {
        const table = document.getElementById('table');
        const tbody = table.querySelector('tbody');
        tbody.innerHTML = '';
        // console.log('populateTableKeys', matchingData);
        // console.log('populateTableKeys', Object.keys(matchingData));
        Object.keys(matchingData).forEach(key => insertKeyIntoTable(key))

        function insertKeyIntoTable(key) {
            // console.log('insertKeyIntoTable', key);
            const newRow = document.createElement('tr');
            const franchiseCell = document.createElement('td');
            newRow.appendChild(franchiseCell);
            franchiseCell.textContent = key;
            tbody.appendChild(newRow);
        }

        // Object.keys(matchingData)
        // const parsedData = JSON.parse(document.getElementById('data').textContent);
        // console.log('populateTableKeys', parsedData);
        // const firstDataItem = parsedData[Object.keys(parsedData)[0]];
        // console.log('firstDataItem', firstDataItem);
        // const table = document.getElementById('table');
        // const tbody = table.querySelector('tbody');
        // tbody.innerHTML = '';
    // console.log(parsedData[Object.keys(parsedData)[0]]);

    // for (let item in firstDataItem) console.log(item)


    // firstDataItem.forEach((franchise, index) => {
    //     console.log(franchise);
    //     const newRow = document.createElement('tr');
    //     const franchiseCell = document.createElement('td');
    //     franchiseCell.textContent = franchise;
    //     tbody.appendChild(newRow);
    // });
    // console.log(Object.keys(parsedData));

    }


    function populateTableHead(data) {
        const parsedData = JSON.parse(document.getElementById('data').textContent);
        const table = document.getElementById('table');
        const theadRow = table.querySelector('thead tr');
        const fragment = document.createDocumentFragment();

        createTopRow();

        function createTopRow() {
            createTh('key');
            for (let item in parsedData) createTh(item)
            theadRow.appendChild(fragment);
        }

        function createTh(text) {
            const th = document.createElement('th');
            th.textContent = text;
            th.setAttribute('data-franchise', text);
            fragment.appendChild(th);
        }
    }

    function populateTableRow(data) {
        console.log('populateTableRow', data);
        const table = document.getElementById('table');
        const theadRow = table.querySelector('thead tr');
        const tbody = table.querySelector('tbody');
        tbody.innerHTML = '';

        const parsedData = JSON.parse(document.getElementById('data').textContent);
        console.log(Object.keys(parsedData));
        Object.keys(parsedData).forEach((franchiseCol, i) => {return x(franchiseCol, i, data)});


        function x(franchiseCol, i, data) {
            const rowColours = ['primary','secondary','success','danger','warning','info','light','dark']
            const newRow = document.createElement('tr');
            newRow.classList.add(`table-${rowColours[i]}`);


        const franchiseCell = document.createElement('td');
        franchiseCell.textContent = franchiseCol;
        franchiseCell.style.width = '100px';
        franchiseCell.classList.add('fw-bold');
        newRow.appendChild(franchiseCell);

        // Create a new table cell for the path
        const pathCell = document.createElement('td');
        pathCell.textContent = `${franchiseCol}/${data.path}`;
        pathCell.style.width = '400px';
        newRow.appendChild(pathCell);



        // Loop through all other properties of the data object and create a new table cell for each
        const theadRow = table.querySelector('thead tr');
        theadRow.innerHTML = '';
        const fCell = document.createElement('td');
                fCell.textContent = 'franchise';
                theadRow.appendChild(fCell);

        const pathCol = document.createElement('td');
        pathCol.textContent = 'path';
        theadRow.appendChild(pathCol);

        for (const [key, value] of Object.entries(data)) {
            if (key !== 'path') {
                const keyCell = document.createElement('td');
                // keyCell.classList.add('fw-bold');
                keyCell.textContent = key;
                const valueCell = document.createElement('td');
                valueCell.textContent = value;
                // valueCell.classList.add('bg-white');
                valueCell.setAttribute('contenteditable', 'true')
                // valueCell.classList.add('cursor-pointer');
                valueCell.style.cursor = 'pointer';
                newRow.appendChild(keyCell);
                newRow.appendChild(valueCell);
                const emptyCell = document.createElement('td');
                emptyCell.textContent = 'key';
                theadRow.appendChild(emptyCell);
                const editableCol = document.createElement('td');
                editableCol.textContent = 'value (editable)';
                editableCol.classList.add('text-danger');
                theadRow.appendChild(editableCol);
            }
        }

        // Add the new row to the table body



        tbody.appendChild(newRow);


        }






    }