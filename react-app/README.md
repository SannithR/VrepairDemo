# Center Routing Admin - React UI

React migration of the JSP Center Routing Admin screen. Uses the **same JSON** and API contract as the existing Spring backend for integration.

## Project Structure

```
react-app/
├── src/
│   ├── api/
│   │   └── centerRoutingApi.js   # API service (same endpoints & JSON as JSP)
│   ├── components/
│   │   ├── CenterRoutingAdmin.jsx
│   │   └── CenterRoutingAdmin.css
│   ├── utils/
│   │   └── gridDataParser.js     # Parses gridData XML from Spring
│   ├── App.jsx
│   ├── App.css
│   └── main.jsx
├── package.json
├── vite.config.js
└── README.md
```

## Same JSON Integration

| JSP Call | React API | JSON Format |
|----------|-----------|-------------|
| `GET_SERVICE_CLASSES` | `getServiceClasses(filterValues)` | `resultData.optionsList: [{optionvalue, optiontext}]` |
| `GET_ROUTING_CRITERIA` | `getRoutingCriteria(...)` | `resultData.gridData: "<Grid>...</Grid>"` (XML) |
| `SAVE_ROUTING_CRITERIA` | `saveRoutingCriteria(...)` | Request: `criteriaJsonObj: JSON.stringify(["priority\|critCode\|critValue\|centers", ...])` |

The gridData is the same TreeGrid XML string; the React app parses it in `gridDataParser.js` for display.

## Setup

1. **Install dependencies:**
   ```bash
   cd react-app
   npm install
   ```

2. **Configure backend URL** in `vite.config.js`:
   ```js
   proxy: {
     '/spring': {
       target: 'http://localhost:8080',  // Your Spring/JSP backend
       changeOrigin: true,
     },
   },
   ```

3. **Set app context** in `src/api/centerRoutingApi.js` if needed:
   ```js
   const APP_CONTEXT = '/vrepair-admin';  // Same as JSP app context
   ```

4. **Run:**
   ```bash
   npm run dev
   ```
   Opens at http://localhost:3000

## Build for Production

```bash
npm run build
```

Output in `dist/`. Deploy to your web server or serve alongside the existing JSP app.

## Backend Compatibility

- **Spring Controller** (`/spring/CenterRoutingAdminController`): Full support. Uses same `command`, `workType`, `serviceClass`, `criteriaVersion`, and `criteriaJsonObj` parameters.
- **Sample REST API** (`/api/v1/`): Optional. See `GetServiceClassCodesRequest_Response.json` and `GetCenterRoutingAdminCriteriaRequest_Response.json` for the alternative JSON structure. You can add a mode in `centerRoutingApi.js` to call these endpoints instead.

## Features

- Inst/Maint and Service Class dropdowns (loaded from same `optionsList` JSON)
- Test Set / System Set radio
- Search, Clear
- Editable criteria grid (Priority, Criteria Value, Centers)
- Reorder, Delete row
- Save for Test, System Submit (same save format)
- Confirmation dialogs
