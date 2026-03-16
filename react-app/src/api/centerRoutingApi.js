/**
 * Real backend API for Center Routing Admin.
 *
 * To switch between MOCK and REAL:
 * - In `CenterRoutingAdmin.jsx`, comment out the mock import and uncomment the real API import.
 *
 * Edit `BASE_URL` below to point to your backend.
 */

// Example: 'http://localhost:8080' or full path to your app context
const BASE_URL = process.env.REACT_APP_CENTER_ROUTING_BASE_URL || '';

function buildUrl(path) {
  if (!BASE_URL) {
    throw new Error(
      'CENTER ROUTING BASE URL is not configured. Set REACT_APP_CENTER_ROUTING_BASE_URL or edit BASE_URL in centerRoutingApi.js.'
    );
  }
  return `${BASE_URL.replace(/\/$/, '')}/${path.replace(/^\//, '')}`;
}

/**
 * Fetch list of service classes.
 * Should return: [{ optionvalue: string, optiontext: string }, ...]
 */
export async function getServiceClasses() {
  const res = await fetch(buildUrl('/center-routing/service-classes'), {
    method: 'GET',
    headers: {
      'Accept': 'application/json',
    },
  });

  if (!res.ok) {
    throw new Error(`HTTP ${res.status} while loading service classes`);
  }

  const data = await res.json();

  // Try to be tolerant of backend shapes
  if (Array.isArray(data)) {
    return data.map((item) => ({
      optionvalue: item.optionvalue ?? item.code ?? item.id ?? '',
      optiontext: item.optiontext ?? item.description ?? item.name ?? '',
    }));
  }

  const list = data.serviceClasses || data.result || data.data || [];
  return (list || []).map((item) => ({
    optionvalue: item.optionvalue ?? item.code ?? item.id ?? '',
    optiontext: item.optiontext ?? item.description ?? item.name ?? '',
  }));
}

/**
 * Fetch routing criteria.
 * Expected to respond with:
 * { criteriaGroups: [...], inputParameters?: {...} }
 */
export async function getRoutingCriteria(instMaintInd, serviceClassCode, activeSetInd) {
  const params = new URLSearchParams({
    instMaintInd: instMaintInd ?? '',
    serviceClassCode: serviceClassCode ?? '',
    activeSetInd: activeSetInd ?? '',
  });

  const res = await fetch(buildUrl(`/center-routing/criteria?${params.toString()}`), {
    method: 'GET',
    headers: {
      'Accept': 'application/json',
    },
  });

  if (!res.ok) {
    throw new Error(`HTTP ${res.status} while loading criteria`);
  }

  const data = await res.json();

  // Normalize shape to what the React component expects
  if (Array.isArray(data.criteriaGroups)) {
    return {
      criteriaGroups: data.criteriaGroups,
      inputParameters: data.inputParameters,
    };
  }

  if (data.data && Array.isArray(data.data.criteriaGroups)) {
    return {
      criteriaGroups: data.data.criteriaGroups,
      inputParameters: data.inputParameters || data.data.inputParameters,
    };
  }

  // Fallback: if the response *is* the array
  if (Array.isArray(data)) {
    return { criteriaGroups: data, inputParameters: undefined };
  }

  return {
    criteriaGroups: [],
    inputParameters: undefined,
  };
}

/**
 * Save routing criteria.
 * Payload should match what your backend expects; we pass through the object
 * from `CenterRoutingAdmin.handleSave`.
 */
export async function saveRoutingCriteria(payload) {
  const res = await fetch(buildUrl('/center-routing/criteria'), {
    method: 'POST',
    headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    },
    body: JSON.stringify(payload),
  });

  if (!res.ok) {
    throw new Error(`HTTP ${res.status} while saving criteria`);
  }

  const data = await res.json();

  // Normalized shape: { resultData: { ... } }
  if (data.resultData) return data;
  if (data.data) return { resultData: data.data };

  return { resultData: data };
}

/**
 * Center Routing Admin API Service
 * Uses Sample API Request Response JSON format for backend integration.
 *
 * Service Class Codes:  GET /api/v1/service-class-codes
 * Center Routing Criteria: GET /api/v1/center-routing-criteria?instMaintInd&serviceClassCode&activeSetInd
 */

const API_BASE = '/vrepair-admin/api/v1';  // Sample API: localhost:8085/vrepair-admin/api/v1

async function parseJsonResponse(res) {
  const text = await res.text();
  if (!text || !text.trim()) {
    throw new Error(`Empty response (${res.status}). Check proxy/backend URL.`);
  }
  try {
    return JSON.parse(text);
  } catch {
    const preview = text.length > 200 ? text.slice(0, 200) + '...' : text;
    throw new Error(`Invalid JSON (${res.status}). Response: ${preview.replace(/\n/g, ' ')}`);
  }
}

/**
 * Service Class Codes - Sample API format
 * GET /api/v1/service-class-codes
 * Response: { status, data: [{ code, description }] }
 */
export async function getServiceClasses() {
  const res = await fetch(`${API_BASE}/service-class-codes`, {
    method: 'GET',
    credentials: 'include',
    headers: { Accept: 'application/json' },
  });
  const json = await parseJsonResponse(res);
  return (json.data ?? []).map(({ code, description }) => ({
    optionvalue: code,
    optiontext: description,
  }));
}

/**
 * Center Routing Criteria - Sample API format
 * GET /api/v1/center-routing-criteria?instMaintInd=M&serviceClassCode=B&activeSetInd=Y
 * Response: { status, inputParameters, data: { criteriaGroups: [...] } }
 */
export async function getRoutingCriteria(workType, serviceClass, criteriaVersion) {
  const params = new URLSearchParams({
    instMaintInd: workType || 'M',
    serviceClassCode: serviceClass || 'A',
    activeSetInd: criteriaVersion || 'N',
  });
  const res = await fetch(`${API_BASE}/center-routing-criteria?${params}`, {
    method: 'GET',
    credentials: 'include',
    headers: { Accept: 'application/json' },
  });
  const json = await parseJsonResponse(res);
  return json.data?.criteriaGroups ?? null;
}

/**
 * Save - use Spring controller if REST save endpoint is not yet available
 */
const springBaseUrl = '/spring/CenterRoutingAdminController';

export async function saveRoutingCriteria({
  workType,
  serviceClass,
  criteriaVersion,
  criteriaJsonObj,
  updateID = 'user1',
  timeFormat = '12HR',
}) {
  const params = new URLSearchParams({
    command: 'SAVE_ROUTING_CRITERIA',
    workType,
    serviceClass,
    criteriaVersion,
    criteriaJsonObj,
    updateID,
    timeFormat,
  });
  const res = await fetch(springBaseUrl, {
    method: 'POST',
    credentials: 'include',
    headers: { 'Content-Type': 'application/x-www-form-urlencoded', Accept: 'application/json' },
    body: params,
  });
  const json = await parseJsonResponse(res);
  return json;
}
