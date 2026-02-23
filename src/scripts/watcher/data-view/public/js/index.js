
window.addEventListener('DOMContentLoaded', (event) => {

    const submitBtn = document.getElementById('submitBtn');


    submitBtn.addEventListener('click', async () => {

        if (!confirm('Are you sure you want to overwrite your local version of Watcher config?')) {
            console.log('User cancelled submit');
            return;
        }

        const response = await fetch('/submit', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
            },
            body: sessionStorage.getItem('watcherConfigDataLocal'),
        });

        const result = await response.json();
        console.log('Success:', result.message);
        // Object.keys(result).forEach(key => console.log(key));
    });


    document.addEventListener('input', e => {
        if (e.target.dataset.kvPair) {
            const localData = JSON.parse(sessionStorage.getItem('watcherConfigDataLocal'))
            const { franchise, path, key } = JSON.parse(e.target.dataset.kvPair.replace("&quot;", '"'));
            const value = e.target.textContent;
            localData[franchise][path][key] = value
            sessionStorage.setItem('watcherConfigDataLocal', JSON.stringify(localData));
        }
    })

});




window.addEventListener('DOMContentLoaded', (event) => {

    (async () => {
        const data = await fetchData()
        sessionStorage.setItem('watcherConfigDataLocal', JSON.stringify(data));
        const localData = JSON.parse(sessionStorage.getItem('watcherConfigDataLocal'))

        async function fetchData() {
            const response = await fetch('/config');
            const data = await response.json();
            return data;
        }


        const dirTree = document.getElementById('dirTree');
        const firstFranchise = Object.keys(localData)[0];
        const pathsWithConfigData = Object.keys(localData[firstFranchise]).map(p => p.split('watcher/').pop());
        pathsWithConfigData.forEach(path => console.log(path));
        populateTableHead(localData)
        // pathsWithConfigData.sort();
        const indexOfGlobal = pathsWithConfigData.indexOf('global');
        const globalData = pathsWithConfigData[indexOfGlobal];
        pathsWithConfigData.splice(indexOfGlobal, 1);
        pathsWithConfigData.splice(0, 0, globalData);

        // Create an instance of VanillaTree
        const tree = new VanillaTree(dirTree);

        // Add each path to the tree
        pathsWithConfigData.forEach(path => {
            if (path === undefined) return
            // if already exists, skip
            if (document.querySelector(`[data-vtree-id="${path}"]`)) return
            const leafLabel = (path !== 'default.aspx' && path.includes('default.aspx')) ? path.replace('default.aspx', '') : path;
            const leafId = (path !== 'global') ? `watcher/${path}` : path;

            // Add the new leaf or branch
            tree.add({
                label: leafLabel,
                id: leafId,
                // parent: parentId
            });

        });

        dirTree.addEventListener('vtree-select', (e) => {
            const localData = JSON.parse(sessionStorage.getItem('watcherConfigDataLocal'))
            const matchingData = localData[firstFranchise][e.detail.id]
            populateTableKeys(matchingData);
            populateFranchiseCols(localData, matchingData.path)
        });

    })();


    });

    function populateFranchiseCols(data, path) {
    const table = document.getElementById('table');
    const tHead = table.querySelector('thead');
    Object.entries(data).forEach(insertCellData)

    function insertCellData(franchise) {
        const index = getCellIndex(franchise);
        const dataToInject = franchise[1][path]
        const tBody = table.querySelector('tbody');
        const rows = Array.from(tBody.querySelectorAll('tr'));
        Object.entries(dataToInject).forEach(([key, value], index) => {
            const cell = document.createElement('td');
            cell.setAttribute('contenteditable', 'true')
            const tempObj = {
                franchise : franchise[0],
                path,
                key,
                value
            }
            cell.setAttribute('data-kv-pair', `${JSON.stringify(tempObj)}`);
            cell.textContent = value;
            rows[index].appendChild(cell);
        })

    }

    function getCellIndex(franchise) {
        const matchingCol = tHead.querySelector(`[data-franchise="${franchise[0]}"]`);
        return matchingCol.cellIndex;
    }

    }


    function populateTableKeys(matchingData) {
    const table = document.getElementById('table');
    const tbody = table.querySelector('tbody');
    tbody.innerHTML = '';
    Object.keys(matchingData).forEach(key => insertKeyIntoTable(key))

    function insertKeyIntoTable(key) {
        // console.log('insertKeyIntoTable', key);
        const newRow = document.createElement('tr');
        const franchiseCell = document.createElement('td');
        newRow.appendChild(franchiseCell);
        franchiseCell.textContent = key;
        tbody.appendChild(newRow);
    }
    }


    function populateTableHead(data) {
    const parsedData = JSON.parse(sessionStorage.getItem('watcherConfigDataLocal'))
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
