# Task Routing Logic Documentation

## Overview

This document describes the task routing logic in the TradeZentrum Flutter app, including TaskGroupId assignment, Up/Down Activity flow, OTP verification, and checklist handling.

---

## TaskGroupId Assignment (Server-Side)

The server assigns `TaskGroupId` when a task is started via `DeclareTaskStartAsync`:

| TaskGroupId | Meaning | When Assigned |
|-------------|---------|---------------|
| `NULL` | Solo Task | Single task for a destination |
| `"P"` | Parent Task | First task when multiple tasks exist for same `TaskDestination` |
| `"C"` | Child Task | 2nd, 3rd... tasks for same `TaskDestination` |

### Server Logic (C#):
```csharp
// Grouping is based on TaskDestination
var tasksByDestination = tasks.GroupBy(t => t.TaskDestination);

// If multiple tasks for same destination:
// - First task gets TaskGroupId = "P" (Parent)
// - Remaining tasks get TaskGroupId = "C" (Child)
```

---

## Task Flow Matrix

| Scenario | Up Activity | Checklist | OTP Required | Down Activity | Accomplish |
|----------|-------------|-----------|--------------|---------------|------------|
| **Solo Task** (`NULL`) | ✅ YES | ✅ YES | ✅ If has Product_Delivery | ✅ YES (optional) | ✅ YES |
| **Parent Task** (`"P"`) | ✅ YES | ✅ YES | ✅ If has Product_Delivery | ✅ YES (optional) | ✅ YES |
| **Child Task** (`"C"`) | ❌ NO | ✅ YES | ❌ NO | ❌ NO | ✅ YES |

---

## Detailed Flow

### Solo/Parent Tasks (TaskGroupId = NULL or "P")

```
HOME (Task List)
    │
    ▼
TASK DETAILS (Up Activity)
    │  ► Start Task
    │  ► Add Transport (optional)
    ▼
CHECKLIST
    │  ► Complete checklist items
    │  ► OTP Verification (if has Product_Delivery)
    ▼
DOWN ACTIVITY (Optional)
    │  ► Add return transport (optional)
    ▼
ACCOMPLISH TASK
    │
    ▼
HOME (Refreshed)
```

### Child Tasks (TaskGroupId = "C")

```
HOME (Task List)
    │
    ▼
CHECKLIST (Direct - Skip Up Activity)
    │  ► Complete checklist items
    │  ► NO OTP Required (shares parent's OTP)
    ▼
ACCOMPLISH TASK (Direct - Skip Down Activity)
    │
    ▼
HOME (Refreshed)
```

---

## OTP Verification Logic

### When OTP is Required

OTP verification banner appears when ALL conditions are met:
1. Task has **"Product_Delivery"** checklist item
2. TaskGroupId is **NOT "C"** (i.e., NULL or "P")
3. OTP is not already verified

### OTP Blocks Checklist Completion

**IMPORTANT:** When OTP is required, checklist items CANNOT be completed until OTP verification is done. The app will show an alert dialog prompting the user to verify the mobile number first.

```dart
// In _updateCheckListItemStatus():
if (_requiredVerifyMobileNumber(checkLists, state.taskDetails!, state)) {
  // Show "OTP Verification Required" dialog
  // Block checklist completion
  return;
}
```

### OTP Group Sharing

When OTP is verified for a Parent task, the verification is stored by `soSystemNo`. Child tasks with the same `soSystemNo` share the parent's OTP verification.

**Client-Side Implementation:**
```dart
// lib/app/providers.dart
class VerifiedOtpNotifier extends StateNotifier<Set<String>> {
  // Tracks soSystemNo values where OTP has been verified
}

// Check: taskState.isOtpVerified returns true if:
// 1. taskOtpVerified is true (server-side), OR
// 2. soSystemNo is in verifiedOtpProvider set (client-side group sharing)
```

---

## Key Implementation Files

### 1. Home Page Routing
**File:** `lib/app/screens/home/home_page.dart`

```dart
/// Determines if task requires Up/Down Activity
bool _requiresUpDownActivity(String? taskGroupId) {
  // Child tasks ("C") skip Up/Down Activity
  // Solo (NULL) and Parent ("P") require Up/Down Activity
  return taskGroupId != "C";
}
```

**Routing Logic:**
- `taskGroupId != "C"` → Navigate to `task_details` (Up Activity)
- `taskGroupId == "C"` → Navigate directly to `checklist`

---

### 2. Checklist Page
**File:** `lib/app/screens/checklist_page.dart`

#### OTP Requirement Check
```dart
bool _requiredVerifyMobileNumber(List<CheckList> list, TaskDetailsData details, TaskState taskState) {
  // Skip if already verified
  if (taskState.isOtpVerified) return false;
  
  // Check for Product_Delivery checklist item
  bool hasProductDelivery = list.any((item) => item.title == "Product_Delivery");
  
  // OTP required only if has Product_Delivery AND not a Child task
  return hasProductDelivery && details.taskGroupId != "C";
}
```

#### Up/Down Activity Requirement Check
```dart
bool _requiresUpDownActivity(String? taskGroupId) {
  return taskGroupId != "C";
}
```

#### Transport Validation (Down Activity is Optional)
```dart
bool _validateTransports(BuildContext context, TaskState state) {
  // Child tasks: skip all validations
  if (!_requiresUpDownActivity(taskGroupId)) return true;
  
  // Solo/Parent: must have started task
  if (taskStartTime == null) return false;
  
  // Down Activity is OPTIONAL - no transport required
  // Only validate if transport exists but is incomplete
  if (transports.isNotEmpty && lastTransport.endLat == null) {
    return false; // Incomplete transport
  }
  return true;
}
```

#### Navigation After Checklist
```dart
void _navigateToNextStep(BuildContext context, TaskState state) {
  if (_requiresUpDownActivity(taskGroupId)) {
    // Solo/Parent: go to Down Activity
    _navigateToDown(context);
  } else {
    // Child: directly accomplish
    _showAccomplishDialog(context, state);
  }
}
```

---

## Checklist Items Reference

| ID | Name | Triggers OTP |
|----|------|--------------|
| 1 | Product_Delivery | ✅ YES |
| 2 | Delivery_Invoice | ✅ YES |
| 3 | Delivery_Challan | ✅ YES |
| 4-17 | Other items | ❌ NO |

**Note:** OTP is triggered by `Product_Delivery` (ID 1) only in current implementation.

---

## Summary Table

| Check | Logic | Result |
|-------|-------|--------|
| Requires Up/Down Activity? | `taskGroupId != "C"` | TRUE for NULL, "P"; FALSE for "C" |
| Requires OTP? | Has Product_Delivery AND `taskGroupId != "C"` | TRUE only for Solo/Parent with Product_Delivery |
| Down Activity Required? | OPTIONAL for all cases | User can skip transport tracking |
| Transport Validation? | Only if transport exists | Warn only if incomplete transport |

---

## Version History

| Date | Change |
|------|--------|
| 2026-02-04 | Initial documentation - Task routing based on TaskGroupId |
| 2026-02-04 | Made Down Activity optional for all task types |
| 2026-02-04 | Updated logic from P/D/B check to != "C" check |
