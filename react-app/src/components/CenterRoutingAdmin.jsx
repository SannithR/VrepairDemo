import { useState, useEffect } from 'react';
// TODO: Replace with '../api/centerRoutingApi' when backend API is ready
import {
  getServiceClasses,
  getRoutingCriteria,
  saveRoutingCriteria,
} from '../data/mockCenterRoutingData';
import { criteriaGroupsToRows } from '../utils/gridDataParser';
export function CenterRoutingAdmin() {
  const [workType, setWorkType] = useState('');
  const [serviceClass, setServiceClass] = useState('');
  const [criteriaVersion, setCriteriaVersion] = useState('N');
  const [serviceClasses, setServiceClasses] = useState([]);
  const [criteriaRows, setCriteriaRows] = useState([]);
  const [loading, setLoading] = useState(false);
  const [message, setMessage] = useState('');
  const [dialog, setDialog] = useState(null);
  const [selectedRowIdx, setSelectedRowIdx] = useState(null);

  // Load service classes when work type changes
  useEffect(() => {
    if (!workType) {
      setServiceClasses([]);
      setServiceClass('');
      return;
    }
    getServiceClasses()
      .then((list) => {
        setServiceClasses(list);
        setServiceClass('');
        setCriteriaRows([]);
      })
      .catch((e) => {
        setMessage('Failed to load service classes: ' + e.message);
      });
  }, [workType]);

  const handleSearch = async () => {
    setMessage('');
    setLoading(true);
    try {
      const result = await getRoutingCriteria(workType, serviceClass, criteriaVersion);
      const criteriaGroups = Array.isArray(result) ? result : result?.criteriaGroups ?? [];
      if (criteriaGroups.length === 0) {
        setDialog('noCriteria');
        setCriteriaRows([]);
      } else {
        const rows = criteriaGroupsToRows(criteriaGroups);
        setCriteriaRows(rows);
      }
    } catch (e) {
      setMessage('Failed to load criteria: ' + e.message);
      setCriteriaRows([]);
    } finally {
      setLoading(false);
    }
  };

  const handleClear = () => {
    setWorkType('');
    setServiceClass('');
    setCriteriaVersion('N');
    setCriteriaRows([]);
    setMessage('');
  };

  // Build export data in same format as JSP: ["priority|critCode|critValue|centers", ...]
  const getExportData = () => {
    return criteriaRows
      .filter((r) => r.col_0 && r.col_0 !== '0')
      .map((r) => `${r.col_0}|${r.col_4 || ''}|${r.col_2 || ''}|${r.col_3 || ''}`);
  };

  const validateData = () => {
    for (let i = 0; i < criteriaRows.length; i++) {
      const r = criteriaRows[i];
      if (r.col_0 && r.col_0 !== '0') {
        if (!(r.col_2 || '').trim() || !(r.col_3 || '').trim()) {
          return {
            valid: false,
            msg: 'priority value or criteria value or centers value is empty for a criteria.',
          };
        }
      } else if ((r.col_2 || '').trim() || (r.col_3 || '').trim()) {
        return {
          valid: false,
          msg: 'priority value or criteria value or centers value is empty for a criteria.',
        };
      }
    }
    return { valid: true };
  };

  const handleSave = async (activeSetInd) => {
    const v = validateData();
    if (!v.valid) {
      setMessage(v.msg);
      return;
    }
    const exportData = getExportData();
    setLoading(true);
    try {
      const res = await saveRoutingCriteria({
        workType,
        serviceClass,
        criteriaVersion: activeSetInd,
        criteriaJsonObj: JSON.stringify(exportData),
      });
      const rd = res?.resultData;
      if (rd?.RESULTSTRING) {
        setDialog('saveOk');
        setMessage(rd.RESULTSTRING);
      } else {
        setMessage(`Successfully saved at ${rd?.updateTime || 'now'}`);
        handleSearch();
      }
    } catch (e) {
      setMessage('Save failed: ' + e.message);
    } finally {
      setLoading(false);
    }
  };

  const handleDelete = () => {
    if (selectedRowIdx == null) return;
    const r = criteriaRows[selectedRowIdx];
    if (!r.col_0) return;
    const samePriority = criteriaRows.filter((x) => x.col_0 === r.col_0);
    if (samePriority.length > 1) {
      setCriteriaRows((prev) => prev.filter((_, i) => i !== selectedRowIdx));
    } else {
      const next = criteriaRows
        .filter((_, i) => i !== selectedRowIdx)
        .map((x) => (x.col_4 === r.col_4 ? { ...x, col_0: '', col_2: '', col_3: '' } : x));
      setCriteriaRows(next);
    }
    setSelectedRowIdx(null);
  };

  const canSearch = workType && serviceClass;
  const hasResults = criteriaRows.length > 0;

  return (
    <div className="page-content" style={{ paddingTop: 0 }}>
      {/* Search criteria section */}
      <div className="section-box">
        <div className="section-box-title">Center Routing Search Criteria</div>
        <div className="section-box-body">
          <div className="field-inline">
            <label className="label" style={{ width: 140 }}>
              Inst / Maint:
            </label>
            <select
              value={workType}
              onChange={(e) => setWorkType(e.target.value)}
              className="select"
            >
              <option value=""> </option>
              <option value="I">INSTALLATION</option>
              <option value="M">MAINTENANCE</option>
            </select>
          </div>

          <div className="field-inline">
            <label className="label" style={{ width: 140 }}>
              Service Class:
            </label>
            <select
              value={serviceClass}
              onChange={(e) => setServiceClass(e.target.value)}
              className="select"
              disabled={!workType}
            >
              <option value=""> </option>
              {serviceClasses.map((s) => (
                <option key={s.optionvalue} value={s.optionvalue}>
                  {s.optiontext}
                </option>
              ))}
            </select>
          </div>

          <div
            className="section-box"
            style={{ border: 'none', marginBottom: 0, marginTop: 8 }}
          >
            <div className="section-box-title" style={{ borderBottom: 'none' }}>
              Criteria Set Version
            </div>
            <div className="section-box-body" style={{ paddingTop: 8 }}>
              <label className="radio-label" style={{ marginRight: 16 }}>
                <input
                  type="radio"
                  name="version"
                  checked={criteriaVersion === 'N'}
                  onChange={() => setCriteriaVersion('N')}
                />
                Test Set
              </label>
              <label className="radio-label">
                <input
                  type="radio"
                  name="version"
                  checked={criteriaVersion === 'Y'}
                  onChange={() => setCriteriaVersion('Y')}
                />
                System Set
              </label>
            </div>
          </div>

          <div
            style={{
              display: 'flex',
              justifyContent: 'flex-end',
              gap: 8,
              marginTop: 12,
            }}
          >
            <button
              onClick={handleSearch}
              disabled={!canSearch || loading}
              className="btn btn-primary"
            >
              Search
            </button>
            <button
              onClick={handleClear}
              disabled={!workType && !serviceClass}
              className="btn btn-secondary"
            >
              Clear
            </button>
          </div>
        </div>
      </div>

      {message && (
        <div
          style={{
            marginBottom: 12,
            padding: '8px 12px',
            border: '1px solid var(--canvas-border)',
            backgroundColor: 'var(--canvas-light-bg)',
            fontSize: 'var(--canvas-text-xs)',
          }}
        >
          {message}
        </div>
      )}

      {hasResults && (
        <>
          <div className="section-box" style={{ marginBottom: 0 }}>
            <div className="section-box-title">Criteria Set</div>
            <div style={{ overflowX: 'auto' }}>
              <table className="table">
                <thead>
                  <tr>
                    <th style={{ width: 80 }}>Priority</th>
                    <th style={{ width: 200 }}>Criteria Description</th>
                    <th style={{ width: 150 }}>Criteria Value</th>
                    <th>Centers</th>
                  </tr>
                </thead>
                <tbody>
                  {criteriaRows.map((row, i) => (
                    <tr
                      key={i}
                      className={selectedRowIdx === i ? 'selected' : ''}
                      onClick={() => setSelectedRowIdx(i)}
                    >
                      <td>{row.col_0}</td>
                      <td>{row.col_0 ? row.col_1 : ''}</td>
                      <td>{row.col_2}</td>
                      <td>{row.col_3}</td>
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
          </div>

          <div className="criteria-bottom-bar">
            <div className="criteria-bottom-bar__left">
              <button
                onClick={() =>
                  setCriteriaRows((r) =>
                    [...r].sort((a, b) =>
                      (a.col_0 || '').localeCompare(b.col_0 || ''),
                    ),
                  )
                }
                className="btn btn-secondary"
              >
                Reorder
              </button>
              <button
                onClick={handleDelete}
                disabled={
                  selectedRowIdx == null || !criteriaRows[selectedRowIdx]?.col_0
                }
                className="btn btn-secondary"
              >
                Delete
              </button>
            </div>

            <div className="criteria-bottom-bar__right">
              <span className="criteria-commit-label">Commit Changes</span>
              <button
                onClick={() => setDialog('saveTest')}
                disabled={criteriaVersion === 'Y'}
                className={`btn ${
                  criteriaVersion === 'Y' ? 'btn-disabled' : 'btn-secondary'
                }`}
              >
                Save for Test
              </button>
              <button
                onClick={() => setDialog('systemSubmit')}
                disabled={criteriaVersion === 'N'}
                className={`btn ${
                  criteriaVersion === 'N' ? 'btn-disabled' : 'btn-primary'
                }`}
              >
                System Submit
              </button>
            </div>
          </div>
        </>
      )}

      {/* Dialogs */}
      {dialog === 'noCriteria' && (
        <>
          <div className="modal-backdrop" onClick={() => setDialog(null)} />
          <div className="modal" onClick={(e) => e.stopPropagation()}>
            <div className="modal-header">
              <span>Center Routing Admin</span>
            </div>
            <div className="modal-body">
              <p>
                No center routing criteria found for this combination. Please
                contact your system administrator.
              </p>
            </div>
            <div className="modal-footer">
              <button
                className="btn btn-primary"
                onClick={() => setDialog(null)}
              >
                OK
              </button>
            </div>
          </div>
        </>
      )}

      {dialog === 'saveTest' && (
        <>
          <div className="modal-backdrop" onClick={() => setDialog(null)} />
          <div className="modal" onClick={(e) => e.stopPropagation()}>
            <div className="modal-header">
              <span>Save center assignment set</span>
            </div>
            <div className="modal-body">
              <p>This will overwrite test values. Are you sure?</p>
            </div>
            <div className="modal-footer">
              <button
                className="btn btn-secondary"
                onClick={() => setDialog(null)}
              >
                No
              </button>
              <button
                className="btn btn-primary"
                onClick={() => {
                  setDialog(null);
                  handleSave('N');
                }}
              >
                Yes
              </button>
            </div>
          </div>
        </>
      )}

      {dialog === 'systemSubmit' && (
        <>
          <div className="modal-backdrop" onClick={() => setDialog(null)} />
          <div className="modal" onClick={(e) => e.stopPropagation()}>
            <div className="modal-header">
              <span>Save center assignment set</span>
            </div>
            <div className="modal-body">
              <p>
                This will overwrite values and become active immediately. Are you
                sure?
              </p>
            </div>
            <div className="modal-footer">
              <button
                className="btn btn-secondary"
                onClick={() => setDialog(null)}
              >
                No
              </button>
              <button
                className="btn btn-primary"
                onClick={() => {
                  setDialog(null);
                  handleSave('Y');
                }}
              >
                Yes
              </button>
            </div>
          </div>
        </>
      )}

      {dialog === 'saveOk' && (
        <>
          <div className="modal-backdrop" onClick={() => setDialog(null)} />
          <div className="modal" onClick={(e) => e.stopPropagation()}>
            <div className="modal-header">
              <span>Save</span>
            </div>
            <div className="modal-body">
              <p>{message || 'Center associations successfully saved.'}</p>
            </div>
            <div className="modal-footer">
              <button
                className="btn btn-primary"
                onClick={() => setDialog(null)}
              >
                OK
              </button>
            </div>
          </div>
        </>
      )}
    </div>
  );
}
