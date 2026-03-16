/**
 * Parses gridData XML string from Spring controller (TreeGrid format)
 * into a flat array of row objects for React display.
 *
 * Same format as JSP: <Grid><Body><B><I col_0="1" col_1="..." col_2="..." col_3="..." col_4="..."/></B></Body></Grid>
 * Columns: col_0=Priority, col_1=Criteria Desc, col_2=Criteria Value, col_3=Centers, col_4=CCode
 */
export function parseGridDataXml(xmlString) {
  if (!xmlString || typeof xmlString !== 'string') return [];

  const rows = [];
  const parser = new DOMParser();
  const doc = parser.parseFromString(xmlString, 'text/xml');

  const items = doc.querySelectorAll('I');
  items.forEach((item) => {
    const row = {
      col_0: item.getAttribute('col_0') ?? '',
      col_1: item.getAttribute('col_1') ?? '',
      col_2: item.getAttribute('col_2') ?? '',
      col_3: item.getAttribute('col_3') ?? '',
      col_4: item.getAttribute('col_4') ?? '',
    };
    rows.push(row);
  });

  return rows;
}

/**
 * Convert criteriaGroups (REST API format) to same row structure as gridData
 * for consistent React display.
 */
export function criteriaGroupsToRows(criteriaGroups) {
  if (!Array.isArray(criteriaGroups)) return [];
  const rows = [];
  criteriaGroups.forEach((group) => {
    const { criteriaCode, criteriaDesc, priorityNum, values } = group;
    (values || []).forEach((v, idx) => {
      const centers = (v.centers || []).map((c) => c.centerName).join(', ');
      rows.push({
        col_0: idx === 0 ? String(priorityNum) : '',
        col_1: criteriaDesc,
        col_2: v.criteriaValue || '',
        col_3: centers,
        col_4: criteriaCode,
      });
    });
    if (!values?.length) {
      rows.push({
        col_0: '',
        col_1: criteriaDesc,
        col_2: '',
        col_3: '',
        col_4: criteriaCode,
      });
    }
  });
  return rows;
}
