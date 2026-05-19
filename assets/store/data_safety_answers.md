# FitFlow — Google Play Data Safety Section

Fill these in at: Play Console → Store listing → Data safety

---

## Section 1: Data Collection and Security

**Does your app collect or share any of the required user data types?**
→ **Yes**

**Is all of the user data collected by your app encrypted in transit?**
→ **N/A** — FitFlow does not transmit any user data. All processing is local.

**Do you provide a way for users to request that their data is deleted?**
→ **Yes** — Users can delete all data via Settings → "Delete My Account & Data"

---

## Section 2: Data Types Collected

### Health and Fitness
| Data type | Collected? | Shared? | Required/Optional | Purpose |
|---|---|---|---|---|
| Fitness info (workout activity) | ✅ Yes | ❌ No | Required | Track workout history and progress |
| Health info (form scores, joint data) | ✅ Yes | ❌ No | Required | Display form analysis results |

### Photos and Videos
| Data type | Collected? | Notes |
|---|---|---|
| Photos | ❌ No | Camera used for real-time analysis only; frames not stored |
| Videos | ❌ No | Camera stream processed live; no video recorded or stored |

### App activity
| Data type | Collected? | Shared? | Purpose |
|---|---|---|---|
| App interactions (screens visited, features used) | ✅ Yes | ❌ No | Improve in-app experience (stored locally) |
| In-app search history | ❌ No | — | — |

### Personal info
| Data type | Collected? | Notes |
|---|---|---|
| Name | ✅ Yes (optional) | User-entered; stored locally only |
| Email address | ❌ No | No account system |

### Device or other IDs
| Data type | Collected? |
|---|---|
| Device IDs | ❌ No |
| Android advertising ID | ❌ No |

### Location
| Data type | Collected? |
|---|---|
| Precise location | ❌ No |
| Approximate location | ❌ No |

---

## Section 3: For Each Data Type — Additional Details

**Fitness info (workout sessions):**
- Collected: Yes
- Ephemeral (not stored beyond session): No — stored in local Isar database
- Processed but not stored: No
- Required for core app functionality: Yes
- Shared with third parties: No
- Used for app functionality: Yes — displays progress, streaks, personal records
- Used for analytics/advertising: No

**Health info (form scores, joint angles):**
- Collected: Yes
- Stored: Yes (local only)
- Shared: No
- Core functionality: Yes — displays form score history and joint heatmap

---

## Section 4: Security Practices

**Does your app use encryption when sending user data across networks?**
→ N/A — no user data is sent across networks

**Does your app follow the Families Policy?**
→ No — app is for adults 18+

**Does your app commit to not selling personal data?**
→ Yes ✅

**Has your app's safety practices been independently verified against a security standard?**
→ No

---

## Summary for Play Console UI

When filling the form in Play Console, select:

1. **Does your app collect or share user data?** → Yes
2. **Data types to declare:**
   - Health and fitness → Fitness info → Collected, not shared, required, for app functionality
   - Health and fitness → Health info → Collected, not shared, required, for app functionality
3. **Data encrypted in transit?** → N/A (not transmitted)
4. **Can users request deletion?** → Yes
5. **Security practices → Does not sell data** → Check this box
6. **Families policy** → No
