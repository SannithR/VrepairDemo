/**
 * Dummy JSON for Center Routing Admin integration.
 * Replace with real API (centerRoutingApi) when backend is ready.
 *
 * Same shape as:
 * - GetServiceClassCodesRequest_Response.json
 * - GetCenterRoutingAdminCriteriaRequest_Response.json
 */

export const MOCK_SERVICE_CLASSES = [
  { code: 'A', description: 'ANY' },
  { code: 'B', description: 'BUSINESS DIGITAL VOICE' },
  { code: 'C', description: 'CARRIER' },
  { code: 'I', description: 'INSTALLATION' },
  { code: 'M', description: 'MAINTENANCE' },
  { code: 'S', description: 'SPECIALS' },
];

export const MOCK_CENTER_ROUTING_CRITERIA = {
  status: 'SUCCESS',
  inputParameters: {
    instMaintInd: 'M',
    serviceClassCode: 'B',
    activeSetInd: 'Y',
  },
  data: {
    criteriaGroups: [
      {
        criteriaCode: 'ENHSVCCLS',
        criteriaDesc: 'ENH SVC CLS',
        dataType: 'A',
        maxLength: 5,
        validValues: '',
        priorityNum: 1,
        values: [
          {
            criteriaValue: '3',
            criteriaValuePriority: 1,
            centers: [
              { centerId: 0, centerName: 'VREPAIR', centerTypeCode: 'IT' },
              { centerId: 724, centerName: 'IT STAFF', centerTypeCode: '' },
            ],
          },
        ],
      },
      {
        criteriaCode: 'APPLID',
        criteriaDesc: 'APPLICATION NAME',
        dataType: 'S',
        maxLength: 10,
        validValues: '',
        priorityNum: 2,
        values: [
          {
            criteriaValue: '8',
            criteriaValuePriority: 2,
            centers: [
              { centerId: 725, centerName: 'TAUNTON NTNOC', centerTypeCode: '' },
              { centerId: 865, centerName: 'ASHBURN NTNOC', centerTypeCode: '' },
              { centerId: 866, centerName: 'PITTSBURG NTNOC', centerTypeCode: '' },
              { centerId: 133, centerName: 'FNOC', centerTypeCode: '' },
            ],
          },
        ],
      },
      {
        criteriaCode: 'STATE',
        criteriaDesc: 'STATE',
        dataType: 'A',
        maxLength: 2,
        validValues: '',
        priorityNum: 3,
        values: [
          { criteriaValue: 'TX', criteriaValuePriority: 3, centers: [{ centerId: 884, centerName: 'WEST MCO', centerTypeCode: '' }] },
          { criteriaValue: 'NY', criteriaValuePriority: 4, centers: [{ centerId: 880, centerName: 'NY DOWNSTATE MCO', centerTypeCode: '' }] },
          { criteriaValue: 'VA', criteriaValuePriority: 5, centers: [{ centerId: 883, centerName: 'POTOMAC MCO', centerTypeCode: '' }] },
          { criteriaValue: 'DC', criteriaValuePriority: 6, centers: [{ centerId: 883, centerName: 'POTOMAC MCO', centerTypeCode: '' }] },
          { criteriaValue: 'FL', criteriaValuePriority: 7, centers: [{ centerId: 884, centerName: 'WEST MCO', centerTypeCode: '' }] },
          { criteriaValue: 'CA', criteriaValuePriority: 8, centers: [{ centerId: 884, centerName: 'WEST MCO', centerTypeCode: '' }] },
          { criteriaValue: 'CT', criteriaValuePriority: 9, centers: [{ centerId: 880, centerName: 'NY DOWNSTATE MCO', centerTypeCode: '' }] },
        ],
      },
    ],
  },
};

/** Same return shape as centerRoutingApi.getServiceClasses() */
export function getServiceClasses() {
  return Promise.resolve(
    MOCK_SERVICE_CLASSES.map(({ code, description }) => ({
      optionvalue: code,
      optiontext: description,
    }))
  );
}

/** Same return shape as centerRoutingApi.getRoutingCriteria() */
export function getRoutingCriteria() {
  return Promise.resolve({
    criteriaGroups: MOCK_CENTER_ROUTING_CRITERIA.data.criteriaGroups,
    inputParameters: MOCK_CENTER_ROUTING_CRITERIA.inputParameters,
  });
}

/** Mock save - no network call. Replace with centerRoutingApi.saveRoutingCriteria when API is ready. */
export function saveRoutingCriteria() {
  return Promise.resolve({
    resultData: { updateTime: new Date().toLocaleString() },
  });
}
