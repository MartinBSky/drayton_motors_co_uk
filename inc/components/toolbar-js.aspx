<!-- Run this code with query ?cmsdebug=true -->
<script>
    (function () {
        function decodeHtml(html) {
            const txt = document.createElement("textarea");
            txt.innerHTML = html;
            return txt.value;
        }
    
        function compareStrings(str1, str2) {
            const longer = str1.length > str2.length ? str1 : str2;
            const shorter = str1.length <= str2.length ? str1 : str2;
            const longerLength = longer.length;
            if (longerLength === 0) return 1.0;
            return (longerLength - editDistance(longer, shorter)) / parseFloat(longerLength);
        }
    
        function editDistance(a, b) {
            const tmp = [];
            for (let i = 0; i <= a.length; i++) tmp[i] = [i];
            for (let j = 0; j <= b.length; j++) tmp[0][j] = j;
    
            for (let i = 1; i <= a.length; i++) {
                for (let j = 1; j <= b.length; j++) {
                    tmp[i][j] = Math.min(
                        tmp[i - 1][j] + 1,
                        tmp[i][j - 1] + 1,
                        tmp[i - 1][j - 1] + (a[i - 1] === b[j - 1] ? 0 : 1)
                    );
                }
            }
            return tmp[a.length][b.length];
        }
    
        function crossReferenceAndHighlight() {
            const gridElements = document.querySelectorAll("div.umb-grid");
            const images = document.querySelectorAll("img");
            const sections = document.querySelectorAll("h3");
    
            sections.forEach(function (section) {
                const sectionName = section.textContent.trim();
                console.log('Processing section:', sectionName);
    
                let table = section.nextElementSibling;
                while (table && table.tagName !== 'TABLE') {
                    table = table.nextElementSibling;
                }
                if (!table) {
                    console.warn('No table found for section:', sectionName);
                    return;
                }
    
                const rows = table.querySelectorAll("tr");
    
                rows.forEach(function (row) {
                    const labelCell = row.querySelector("td:first-child");
                    const valueCell = row.querySelector("td:last-child");
                    if (!labelCell || !valueCell) return;
    
                    const labelText = labelCell.textContent.trim().toLowerCase();
                    const cleanValue = decodeHtml(valueCell.innerHTML)
                        .replace(/&nbsp;/g, ' ')
                        .replace(/<[^>]+>/g, '')
                        .replace(/\s+/g, ' ')
                        .replace(/[\u200B-\u200D\uFEFF]/g, '') // Remove invisible characters
                        .trim();
    
                    console.log('Label:', labelText);
                    console.log('Value:', cleanValue);
    
                    // === GRID MATCHING ===
                    if (labelText === 'grid') {
                        let matchFound = false;
    
                        gridElements.forEach(function (gridElement) {
                            const clone = gridElement.cloneNode(true);
                            const existingLabel = clone.querySelector('.match-label');
                            if (existingLabel) existingLabel.remove();
    
                            const gridContent = clone.textContent
                                .replace(/\s+/g, ' ')
                                .replace(/[\u200B-\u200D\uFEFF]/g, '') // Remove invisible characters
                                .trim();
    
                            const similarity = compareStrings(gridContent, cleanValue);
    
                            console.log('Grid Content:', gridContent);
                            console.log('Similarity Score:', similarity);
    
                            if (gridContent === cleanValue || similarity >= 0.5) {
                                matchFound = true;
                                gridElement.classList.add('grid-matched');
                                const label = document.createElement('div');
                                label.className = 'match-label';
                                label.textContent = sectionName + " Grid" + (gridContent !== cleanValue ? " (Partial Match)" : "");
                                gridElement.appendChild(label);
                            }
                        });
    
                        if (!matchFound) {
                            gridElements.forEach(function (gridElement) {
                                if (!gridElement.querySelector('.match-label')) {
                                    gridElement.classList.add('grid-unmatched');
                                    const label = document.createElement('div');
                                    label.className = 'match-label unmatched';
                                    label.textContent = "Not Matched";
                                    gridElement.appendChild(label);
                                }
                            });
                            console.warn('No grid matched for:', cleanValue);
                        }
                    }
    
                    // === IMAGE MATCHING ===
                    if (['image', 'largeimage', 'smallimage'].includes(labelText)) {
                        images.forEach(function (img) {
                            const imgSrc = img.getAttribute('src')?.trim();
                            console.log('Comparing image:', imgSrc, 'with value:', cleanValue);
                            if (imgSrc && imgSrc === cleanValue) {
                                img.classList.add('image-matched');
    
                                const wrapper = img.parentElement;
                                if (!wrapper.querySelector('.match-label')) {
                                    const label = document.createElement('div');
                                    label.className = 'match-label';
                                    label.textContent = sectionName + " Image";
                                    wrapper.style.position = 'relative';
                                    wrapper.appendChild(label);
                                }
                            }
                        });
                    }
                });
            });
        }
    
        window.addEventListener('load', function () {
            const urlParams = new URLSearchParams(window.location.search);
            const isCmsDebug = urlParams.get('cmsdebug') === 'true';
            if (isCmsDebug) {
                console.info('CMS Debug Mode On — Cross Referencing Content');
                crossReferenceAndHighlight();
            }
        });
    })();
    </script>
<style>
    /* Labels added to matched elements */
    .match-label {
        position: absolute;
        top: 0;
        left: 0;
        background: rgba(0, 128, 0, 0.8);
        color: white;
        font-size: 12px;
        padding: 2px 5px;
        z-index: 10;
        font-family: monospace;
    }

    /* Unmatched grid block styling */
    .grid-unmatched {
        outline: 2px dashed red;
        position: relative;
    }

    /* Matched grid block styling */
    .grid-matched {
        outline: 2px dashed limegreen;
        position: relative;
    }

    /* Image match styling */
    .image-matched {
        outline: 3px dashed blue;
    }
</style>